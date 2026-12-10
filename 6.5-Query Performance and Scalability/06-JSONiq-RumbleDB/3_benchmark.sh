#!/usr/bin/env bash
# Step 3 - run + time the T2/T3 queries on RumbleDB, with COLD-cache and HOT-cache timing.
#
# Query TEXT is loaded from the conciseness folder (single source of truth), NOT from local
# .jq files:
#     ../../6.3-Syntactic Conciseness/06-JSONiq/biomedical/T2.jq, T3.jq
#     ../../6.3-Syntactic Conciseness/06-JSONiq/organic-polymer/T2.jq, T3.jq
# Stage each query beside its relative data inputs in WORK_DIR.
# Measure the full Java process with /usr/bin/time. RUNS is the hot-cache
# total and WARMUP specifies how many first executions are discarded.
# DO_COLD=1 enables a separate first-execution probe after dropping the OS page cache.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
JAR="${JAR:-$HERE/rumbledb-1.22.0-standalone.jar}"
WORK_DIR="${WORK_DIR:-$HERE/work}"
CONCISE="$HERE/../../6.3-Syntactic Conciseness/06-JSONiq"
RUNS="${RUNS:-10}"
WARMUP="${WARMUP:-2}"
DO_COLD="${DO_COLD:-0}"
JAVA_BIN="${JAVA_BIN:-java}"
TIME_BIN="${TIME_BIN:-/usr/bin/time}"
if [[ ! "$RUNS" =~ ^[0-9]+$ || ! "$WARMUP" =~ ^[0-9]+$ ]] || (( RUNS - WARMUP < 2 )); then
    echo "Set nonnegative integer WARMUP and RUNS >= WARMUP + 2." >&2
    exit 1
fi

# query label -> conciseness query file
QUERIES=(
    "biomedical_T2:$CONCISE/biomedical/T2.jq"
    "biomedical_T3:$CONCISE/biomedical/T3.jq"
    "polymer_T2:$CONCISE/organic-polymer/T2.jq"
    "polymer_T3:$CONCISE/organic-polymer/T3.jq"
)

[ -f "$JAR" ] || { echo "ERROR: RumbleDB jar not found at $JAR (set JAR=...)" >&2; exit 1; }
[ -d "$WORK_DIR" ] || { echo "ERROR: $WORK_DIR not found. Run: bash 2_load.sh" >&2; exit 1; }
JAR="$(cd "$(dirname "$JAR")" && pwd)/$(basename "$JAR")"
WORK_DIR="$(cd "$WORK_DIR" && pwd)"

# stats over a file of one wallclock-seconds value per line
report_stats() {
    awk '
    { x[NR] = $1; sum += $1 }
    END {
        n = NR; mean = sum / n
        if (n > 1) { for (i = 1; i <= n; i++) ss += (x[i]-mean)*(x[i]-mean); std = sqrt(ss/(n-1)) }
        else std = 0
        printf("    runs = %d\n", n)
        printf("    mean = %.6f s\n", mean)
        printf("    sample_stddev = %.6f s\n", std)
    }' "$1"
}

run_timed() {
    local qfile="$1" time_file="$2"
    ( cd "$WORK_DIR" &&
      "$TIME_BIN" -f "%e" -o "$time_file" "$JAVA_BIN" -jar "$JAR" run "$qfile" >/dev/null )
}

echo "RumbleDB: $RUNS total hot-cache runs, first $WARMUP discarded"
echo "Queries sourced from: $CONCISE"
echo "Working dir (staged docs): $WORK_DIR"

for entry in "${QUERIES[@]}"; do
    label="${entry%%:*}"
    qfile="${entry#*:}"
    [ -f "$qfile" ] || { echo "ERROR: query file not found: $qfile" >&2; exit 1; }

    echo "==================== $label ($qfile) ===================="

    staged_query="benchmark_${label}.jq"
    cp "$qfile" "$WORK_DIR/$staged_query"
    sample="$WORK_DIR/${label}_last_time.txt"
    hot_times="$WORK_DIR/${label}_hot_times.txt"

    if [ "$DO_COLD" = "1" ]; then
        echo "  [COLD probe] first process after dropping the OS page cache"
        sudo sh -c 'sync; echo 3 > /proc/sys/vm/drop_caches'
        cold_times="$WORK_DIR/${label}_cold_times.txt"
        run_timed "$staged_query" "$cold_times"
        cat "$cold_times"
    fi

    echo "  [HOT cache]"
    : > "$hot_times"
    for i in $(seq 1 "$RUNS"); do
        run_timed "$staged_query" "$sample"
        phase=warm-up
        if (( i > WARMUP )); then
            cat "$sample" >> "$hot_times"
            phase=measured
        fi
        echo "    $phase $i: $(cat "$sample") s"
    done
    report_stats "$hot_times"
    echo
done

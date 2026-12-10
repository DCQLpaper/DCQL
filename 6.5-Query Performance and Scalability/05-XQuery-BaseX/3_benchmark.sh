#!/usr/bin/env bash
# Step 3 — hot-cache execution-time benchmark for the XQuery/BaseX §6.5 reproduction.
#
# Times the four §6.3 queries (biomedical T2/T3 + organic-polymer T2/T3). The query
# TEXT is NOT hardcoded here: each query is read verbatim from the conciseness folder
#   ../../6.3-Syntactic Conciseness/05-XQuery/biomedical/{T2,T3}.xq
#   ../../6.3-Syntactic Conciseness/05-XQuery/organic-polymer/{T2,T3}.xq
# and evaluated by a generated BaseX unit-test wrapper.
#
# RUNS is the total number of executions per query. Discard the first WARMUP
# BaseX-reported test durations, then summarize the remaining durations.
#
# Run after 2_load.sh, from this folder:  ./3_benchmark.sh
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$HERE"

RUNS="${RUNS:-10}"
WARMUP="${WARMUP:-2}"
if [[ ! "$RUNS" =~ ^[0-9]+$ || ! "$WARMUP" =~ ^[0-9]+$ ]] || (( RUNS - WARMUP < 2 )); then
    echo "Set nonnegative integer WARMUP and RUNS >= WARMUP + 2." >&2
    exit 1
fi
BASEX="${BASEX:-./bin/basex}"
if [ ! -x "$BASEX" ]; then
    if command -v basex >/dev/null 2>&1; then
        BASEX="$(command -v basex)"
    else
        echo "Error: BaseX executable not found (set BASEX=... or put ./bin/basex)" >&2
        exit 1
    fi
fi

# Query sources in the conciseness folder.
CONC="$HERE/../../6.3-Syntactic Conciseness/05-XQuery"
BIO_T2="$CONC/biomedical/T2.xq"
BIO_T3="$CONC/biomedical/T3.xq"
POLY_T2="$CONC/organic-polymer/T2.xq"
POLY_T3="$CONC/organic-polymer/T3.xq"

for q in "$BIO_T2" "$BIO_T3" "$POLY_T2" "$POLY_T3"; do
    if [ ! -f "$q" ]; then
        echo "Error: query file not found: $q" >&2
        exit 1
    fi
done

WORK_DIR="${BASEX_BENCH_WORK_DIR:-/tmp/basex_exec_bench}"
OUT_DIR="$WORK_DIR/hot_outputs"
mkdir -p "$OUT_DIR"

# The biomedical queries are written against the bare /json/_ context, so the
# tcga_cases DB is opened as the query context with `-i`. The polymer queries open
# their databases explicitly via db:get(...), so they need no input context.
BIO_CTX="tcga_cases"

extract_exec_time_sec() {
    local log_file="$1"
    awk '
    {
        if (match($0, /<testsuite[[:space:]][^>]*>/)) {
            suite = substr($0, RSTART, RLENGTH)
            if (suite !~ / tests="1"/ || suite !~ / failures="0"/ || suite !~ / errors="0"/) exit
            if (match(suite, / time="PT[0-9.]+S"/)) {
                s = substr(suite, RSTART, RLENGTH)
                sub(/^.*time="PT/, "", s); sub(/S".*$/, "", s)
                printf("%.9f\n", s)
            }
            exit
        }
    }
    ' "$log_file"
}

calc_stats() {
    local file="$1"
    awk '
    { x[NR] = $1; sum += $1 }
    END {
        n = NR
        if (n == 0) { print "No timing data."; exit }
        mean = sum / n
        if (n > 1) { for (i = 1; i <= n; i++) ss += (x[i] - mean) * (x[i] - mean); std = sqrt(ss / (n - 1)) }
        else std = 0
        printf("runs = %d\n", n)
        printf("mean = %.9f s\n", mean)
        printf("mean = %.6f ms\n", mean * 1000)
        printf("sample_stddev = %.9f s\n", std)
        printf("sample_stddev = %.6f ms\n", std * 1000)
    }
    ' "$file"
}

write_suite() {
    local query_file="$1" input_db="$2" dir="$3" bindings='map {}'
    mkdir -p "$dir"
    cp "$query_file" "$dir/query.xq"
    if [ "$input_db" = "$BIO_CTX" ]; then
        bindings='map { "": db:open("tcga_cases") }'
    fi
    cat > "$dir/benchmark.xqm" <<EOF
module namespace bench = "urn:dcql:benchmark";
declare %unit:test function bench:run() {
  let \$query := file:read-text(resolve-uri("query.xq", static-base-uri()))
  return prof:void(xquery:eval(\$query, $bindings))
};
EOF
}

# benchmark <label> <query_file> <input_db_or_empty> <time_file>
benchmark() {
    local label="$1" query_file="$2" input_db="$3" time_file="$4" phase
    local suite_dir="$OUT_DIR/$label"
    write_suite "$query_file" "$input_db" "$suite_dir"
    : > "$time_file"

    echo "Hot cache benchmark: $label, $RUNS total runs, first $WARMUP discarded"
    for i in $(seq 1 "$RUNS"); do
        local log="$OUT_DIR/${label}_run_$i.log"
        "$BASEX" -t "$suite_dir/benchmark.xqm" > "$log" 2>&1
        t=$(extract_exec_time_sec "$log")
        if [ -z "$t" ]; then
            echo "Error: failed to extract BaseX execution time for $label." >&2
            cat "$log" >&2
            exit 1
        fi
        phase=warm-up
        if (( i > WARMUP )); then
            echo "$t" >> "$time_file"
            phase=measured
        fi
        ms=$(awk -v t="$t" 'BEGIN { printf "%.6f", t * 1000 }')
        echo "$label $phase run $i: ${ms} ms"
    done
    echo
}

benchmark "biomedical_T2" "$BIO_T2"  "$BIO_CTX" "$WORK_DIR/biomedical_T2_times.txt"
benchmark "biomedical_T3" "$BIO_T3"  ""         "$WORK_DIR/biomedical_T3_times.txt"
benchmark "polymer_T2"    "$POLY_T2" ""         "$WORK_DIR/polymer_T2_times.txt"
benchmark "polymer_T3"    "$POLY_T3" ""         "$WORK_DIR/polymer_T3_times.txt"

echo "========== Hot cache BaseX execution-time results =========="
echo;  echo "Biomedical T2:"; calc_stats "$WORK_DIR/biomedical_T2_times.txt"
echo;  echo "Biomedical T3:"; calc_stats "$WORK_DIR/biomedical_T3_times.txt"
echo;  echo "Organic-polymer T2:"; calc_stats "$WORK_DIR/polymer_T2_times.txt"
echo;  echo "Organic-polymer T3:"; calc_stats "$WORK_DIR/polymer_T3_times.txt"

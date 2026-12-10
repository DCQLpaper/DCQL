package com.example.oqltest.runner;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;
import org.hibernate.SessionFactory;
import org.hibernate.stat.Statistics;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * Consolidated OQL-over-Hibernate benchmark runner.
 *
 * <p>Replaces the previous one-file-per-query scripts (1T2 / 1T3 / 1T3std /
 * 2T2 / 2T3). It times the FOUR T2/T3 queries of the two datasets:
 *
 * <ul>
 *   <li>biomedical T2 / T3 — JPQL over the entity classes (CaseEntity, ...)</li>
 *   <li>organic-polymer T2 / T3 — native SQL over the 5 {@code public} tables</li>
 * </ul>
 *
 * <p>The query TEXT is NOT embedded here. It is loaded at runtime from the
 * shared conciseness folder so the performance run executes the exact same
 * statements measured for conciseness:
 *
 * <pre>
 *   ../../6.3-Syntactic Conciseness/02-OQL/biomedical/T2.jpql       (JPQL)
 *   ../../6.3-Syntactic Conciseness/02-OQL/biomedical/T3.jpql       (JPQL)
 *   ../../6.3-Syntactic Conciseness/02-OQL/organic-polymer/T2.sql   (native SQL)
 *   ../../6.3-Syntactic Conciseness/02-OQL/organic-polymer/T3.sql   (native SQL)
 * </pre>
 *
 * <p>The warm-cache run uses ten total executions by default. The first two
 * are warm-up executions. Client time surrounds {@code getResultList()}.
 * Hibernate statistics are reported as diagnostics.
 */
@Component
public class QueryBenchmarkRunner implements CommandLineRunner {

    @PersistenceContext
    private EntityManager entityManager;

    private final EntityManagerFactory entityManagerFactory;

    public QueryBenchmarkRunner(EntityManagerFactory entityManagerFactory) {
        this.entityManagerFactory = entityManagerFactory;
    }

    private static final int TOTAL_ROUNDS = Integer.getInteger("benchmark.runs", 10);
    private static final int WARMUP_ROUNDS = Integer.getInteger("benchmark.warmup", 2);
    private static final String CASE = System.getProperty("benchmark.case", "");
    private static final Integer EXPECTED_ROWS = Integer.getInteger("benchmark.expectedRows");
    private static final String EXPECTED_TSV = System.getProperty("benchmark.expectedTsv", "");

    /**
     * Directory holding the shared query statements, resolved relative to the
     * Maven project root (the working directory when running `mvn ...`).
     * Override with -Dqueries.dir=/abs/path if needed.
     */
    private static final String DEFAULT_QUERIES_DIR = "../../6.3-Syntactic Conciseness/02-OQL";

    /** Describes one query to benchmark. */
    private enum QueryType { JPQL, SQL }

    private static final class BenchmarkCase {
        final String label;
        final String relativePath;   // relative to the queries dir
        final QueryType type;

        BenchmarkCase(String label, String relativePath, QueryType type) {
            this.label = label;
            this.relativePath = relativePath;
            this.type = type;
        }
    }

    private static final List<BenchmarkCase> CASES = List.of(
            new BenchmarkCase("biomedical T2 (JPQL)", "biomedical/T2.jpql", QueryType.JPQL),
            new BenchmarkCase("biomedical T3 (JPQL)", "biomedical/T3.jpql", QueryType.JPQL),
            new BenchmarkCase("organic-polymer T2 (native SQL)", "organic-polymer/T2.sql", QueryType.SQL),
            new BenchmarkCase("organic-polymer T3 (native SQL)", "organic-polymer/T3.sql", QueryType.SQL)
    );

    @Override
    @Transactional
    public void run(String... args) throws Exception {
        if (WARMUP_ROUNDS < 0 || TOTAL_ROUNDS - WARMUP_ROUNDS < 2) {
            throw new IllegalArgumentException("Use at least two measured executions.");
        }
        Path queriesDir = Path.of(System.getProperty("queries.dir", DEFAULT_QUERIES_DIR));

        SessionFactory sessionFactory = entityManagerFactory.unwrap(SessionFactory.class);
        Statistics statistics = sessionFactory.getStatistics();
        statistics.setStatisticsEnabled(true);

        System.out.println("==================================================");
        System.out.println("OQL / Hibernate query benchmark (T2 / T3, 4 queries)");
        System.out.println("Query-statement source directory: " + queriesDir.toAbsolutePath());
        System.out.println("Client timing: System.nanoTime() around getResultList() (Hibernate statistics are diagnostic)");
        System.out.println("==================================================\n");

        if ((EXPECTED_ROWS != null || !EXPECTED_TSV.isEmpty()) && CASE.isEmpty()) {
            throw new IllegalArgumentException("Select one workload with benchmark.case before verifying results.");
        }
        if (!CASE.isEmpty() && CASES.stream().noneMatch(bc -> bc.relativePath.equals(CASE))) {
            throw new IllegalArgumentException("Unknown benchmark.case: " + CASE);
        }
        for (BenchmarkCase bc : CASES) {
            if (!CASE.isEmpty() && !bc.relativePath.equals(CASE)) continue;
            Path queryPath = queriesDir.resolve(bc.relativePath);
            String queryText = Files.readString(queryPath).trim();
            benchmark(statistics, bc, queryText);
        }
    }

    private void benchmark(Statistics statistics, BenchmarkCase bc, String queryText) {
        System.out.println("##################################################");
        System.out.println("# " + bc.label);
        System.out.println("# File: " + bc.relativePath);
        System.out.println("##################################################");
        System.out.println("---------- query statement ----------");
        System.out.println(queryText);
        System.out.println("------------------------------\n");

        System.out.println("Complete result retrieval");
        if (!EXPECTED_TSV.isEmpty()) {
            runOnce(statistics, bc, queryText, false, 0, "preflight");
        }
        System.out.printf("Total executions: %d; discard first %d as warm-up%n", TOTAL_ROUNDS, WARMUP_ROUNDS);
        List<Long> elapsedNsList = new ArrayList<>();
        long totalQueryCount = 0;
        for (int round = 1; round <= TOTAL_ROUNDS; round++) {
            boolean measured = round > WARMUP_ROUNDS;
            QueryRunResult result = runOnce(statistics, bc, queryText, round == WARMUP_ROUNDS + 1,
                    round, measured ? "measured" : "warm-up");
            if (measured) {
                elapsedNsList.add(result.elapsedNs);
                totalQueryCount += result.queryExecutionCount;
            }
        }

        double meanNs = elapsedNsList.stream().mapToLong(Long::longValue).average().orElseThrow();
        double squaredDiffSum = 0;
        for (long value : elapsedNsList) {
            double diff = value - meanNs;
            squaredDiffSum += diff * diff;
        }
        double sampleSdNs = Math.sqrt(squaredDiffSum / (elapsedNsList.size() - 1));
        System.out.println("Measured executions: " + elapsedNsList.size());
        System.out.println("Query executions recorded by Hibernate (diagnostic): " + totalQueryCount);
        System.out.printf("Client mean: %.6f ms%n", meanNs / 1_000_000.0);
        System.out.printf("Client sample SD: %.6f ms%n", sampleSdNs / 1_000_000.0);
    }

    @SuppressWarnings("unchecked")
    private QueryRunResult runOnce(
            Statistics statistics,
            BenchmarkCase bc,
            String queryText,
            boolean printResult,
            int round,
            String phase
    ) {
        statistics.clear();

        Query query;
        if (bc.type == QueryType.JPQL) {
            query = entityManager.createQuery(queryText);
        } else {
            query = entityManager.createNativeQuery(queryText);
        }

        // Bind the named parameters used by each statement (only if present in
        // the loaded text). Polymer T2/T3 use SQL literals -> no binding.
        bindParameters(query, queryText, bc);

        long startNs = System.nanoTime();
        List<Object[]> results = query.getResultList();
        long endNs = System.nanoTime();
        if (EXPECTED_ROWS != null && results.size() != EXPECTED_ROWS) {
            throw new IllegalStateException("Expected " + EXPECTED_ROWS + " rows; got " + results.size());
        }
        if (phase.equals("preflight")) {
            verifyProjection(results);
        }

        long elapsedNs = endNs - startNs;
        long queryExecutionCount = statistics.getQueryExecutionCount();

        System.out.printf(
                "%s round %d done, elapsed: %.3f μs / %.6f ms, result count: %d%n",
                phase, round, elapsedNs / 1000.0, elapsedNs / 1_000_000.0, results.size());

        if (printResult) {
            System.out.println("\n---------- sample query results (up to 5 rows) ----------");
            int shown = 0;
            for (Object row : results) {
                if (shown++ >= 5) break;
                if (row instanceof Object[]) {
                    System.out.println(Arrays.toString((Object[]) row));
                } else {
                    System.out.println(row);
                }
            }
            System.out.println("--------------------------------------------\n");
        }

        return new QueryRunResult(elapsedNs, queryExecutionCount);
    }


    private static void verifyProjection(List<?> rows) {
        try {
            List<String> expected = Files.readAllLines(Path.of(EXPECTED_TSV)).stream().sorted().toList();
            List<String> actual = rows.stream().map(row -> encodeRow(row)).sorted().toList();
            if (!expected.equals(actual)) {
                throw new IllegalStateException("Expected projection differs from Hibernate results");
            }
        } catch (java.io.IOException error) {
            throw new java.io.UncheckedIOException(error);
        }
    }

    private static String encodeRow(Object row) {
        Object[] fields = row instanceof Object[] ? (Object[]) row : new Object[] {row};
        return Arrays.stream(fields).map(value -> value == null ? "\\N"
                : value.toString().replace("\\", "\\\\").replace("\t", "\\t")
                    .replace("\r", "\\r").replace("\n", "\\n"))
                .collect(java.util.stream.Collectors.joining("\t"));
    }

    /**
     * Bind only the named parameters that actually appear in the query text,
     * with the experiment values used by the original benchmark scripts.
     */
    private void bindParameters(Query query, String queryText, BenchmarkCase bc) {
        // biomedical T2 — point query by case_id
        if (queryText.contains(":caseId")) {
            query.setParameter("caseId", "00016c8f-a0be-4319-9c42-4f3bcd90ac92");
        }
        // biomedical T3 — multi-join filtered screen
        if (queryText.contains(":projectIds")) {
            query.setParameter("projectIds", Arrays.asList("TCGA-KIRC", "TARGET-WT"));
            query.setParameter("deadStatus", "Dead");
            query.setParameter("diagnosisKeyword", "%renal cell carcinoma%");
            query.setParameter("sampleType", "Primary Tumor");
            query.setParameter("preservationMethods",
                    Arrays.asList("Snap Frozen", "Snap-Frozen", "OCT"));
            query.setParameter("analyteType", "RNA");
            query.setParameter("minConcentration", 0.1);
        }
        // organic-polymer native SQL uses literals; bind here only if a future
        // parameterised variant is supplied.
        if (queryText.contains(":polymerName")) {
            query.setParameter("polymerName", "1252 (PA66-48%, PA6T-52%)");
        }
        if (queryText.contains(":category")) {
            query.setParameter("category", "Semi-Aromatic");
            query.setParameter("tmThreshold", 280);
            query.setParameter("strengthThreshold", 150);
            query.setParameter("speedThreshold", 50);
        }
    }

    private static final class QueryRunResult {
        final long elapsedNs;
        final long queryExecutionCount;

        QueryRunResult(long elapsedNs, long queryExecutionCount) {
            this.elapsedNs = elapsedNs;
            this.queryExecutionCount = queryExecutionCount;
        }
    }
}

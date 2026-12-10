# Biomedical and organic-polymer query execution

The conciseness corpus describes the logical workloads. The performance
directory provides the executable requests, data loaders, and complete-result
timing commands. See the [benchmark overview](../6.5-Query%20Performance%20and%20Scalability/) and
[input configuration](../6.5-Query%20Performance%20and%20Scalability/6.5.3-full_retrieval/scalability_inputs.md).

## Biomedical

The converters merge clinical and biospecimen records by `case_id`. The
biomedical T3 workload filters project membership and qualifying sample data.
The [DCQL Elasticsearch request](../6.5-Query%20Performance%20and%20Scalability/6.5.3-full_retrieval/biomedical_t3.es.json)
projects case IDs. The MongoDB and Hibernate queries return aliquot-level
projections, including case ID, aliquot ID, and concentration. SQL also includes
project and diagnosis fields, and N1QL returns distinct case IDs. Record the
projection and returned count for each engine before collecting timings.

## Organic polymer

The input set contains polyamide materials, processing records, and PA6T data.
The converters normalize property names and category values. Organic-polymer
T2 locates a processing record and its WAXD value. Organic-polymer T3 checks
the thermal and tensile conditions on the same material sample and the
injection-speed condition on linked processing records. The
[DCQL preparation example](../6.5-Query%20Performance%20and%20Scalability/07-DCQL-NMDMS/README.md#organic-polymer-t3)
uses an explicit material identifier for the association.

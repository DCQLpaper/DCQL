CREATE SCHEMA IF NOT EXISTS dcql_rq4_jsonschema;

CREATE TABLE IF NOT EXISTS dcql_rq4_jsonschema.template_library (
    template_id text PRIMARY KEY,
    domain text NOT NULL CHECK (domain IN ('stainless-steel', 'organic-polymer')),
    category integer,
    schema_doc jsonb NOT NULL CHECK (
        jsonb_typeof(schema_doc) = 'object'
        AND schema_doc ? '$schema'
        AND schema_doc->>'$schema' = 'https://json-schema.org/draft/2020-12/schema'
    ),
    schema_constraints jsonb NOT NULL
);

INSERT INTO dcql_rq4_jsonschema.template_library
    (template_id, domain, category, schema_doc, schema_constraints)
SELECT item->>'template_id', item->>'domain',
       (item->>'category')::integer, item->'schema_doc', item->'schema_constraints'
FROM rq4_jsonschema_input
ON CONFLICT (template_id) DO NOTHING;

DO $verify_input$
BEGIN
    IF (SELECT count(*) FROM dcql_rq4_jsonschema.template_library) <> 60 OR EXISTS (
        SELECT 1
        FROM rq4_jsonschema_input AS input
        LEFT JOIN dcql_rq4_jsonschema.template_library AS stored ON stored.template_id = input.item->>'template_id'
        WHERE to_jsonb(stored) IS DISTINCT FROM input.item
    ) THEN
        RAISE EXCEPTION 'The PostgreSQL JSON Schema library differs from the 60-template snapshot';
    END IF;
END
$verify_input$;

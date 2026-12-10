SELECT template_id, schema_doc
FROM dcql_rq4_jsonschema.template_library
WHERE JSON_EXISTS(schema_doc, 'strict $.** ? (exists(@.properties."炉号"))' FALSE ON ERROR)
  AND JSON_EXISTS(schema_doc, 'strict $.** ? (exists(@.properties."试批号"))' FALSE ON ERROR);

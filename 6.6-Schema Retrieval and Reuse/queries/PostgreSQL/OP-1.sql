SELECT template_id, schema_doc
FROM dcql_rq4_jsonschema.template_library
WHERE JSON_EXISTS(schema_doc, 'strict $.** ? (exists(@.properties."高聚物名称"))' FALSE ON ERROR);

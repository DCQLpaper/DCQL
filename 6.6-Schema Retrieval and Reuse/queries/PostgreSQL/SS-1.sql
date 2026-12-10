SELECT template_id, schema_doc
FROM dcql_rq4_jsonschema.template_library
WHERE JSON_EXISTS(schema_doc, 'strict $.** ? (exists(@.properties."不锈钢牌号"))' FALSE ON ERROR);

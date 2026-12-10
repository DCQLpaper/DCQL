SELECT template_id, schema_doc
FROM dcql_rq4_jsonschema.template_library
WHERE JSON_EXISTS(schema_doc, 'strict $.** ? (exists(@.properties."样品编号"))' FALSE ON ERROR)
  AND JSON_EXISTS(schema_doc, 'strict $.** ? (exists(@.properties."测试标准"))' FALSE ON ERROR);

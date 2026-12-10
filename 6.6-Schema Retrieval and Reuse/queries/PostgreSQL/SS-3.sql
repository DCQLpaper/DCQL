SELECT template_id, schema_doc
FROM dcql_rq4_jsonschema.template_library
WHERE JSON_EXISTS(schema_doc, 'strict $.properties."基本信息" ? (@.properties."模拟电位".type == "number")' FALSE ON ERROR)
   OR JSON_EXISTS(schema_doc, 'strict $.properties."基本信息" ? (@.properties."模拟温度".type == "number")' FALSE ON ERROR);

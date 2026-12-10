SELECT template_id, schema_doc
FROM dcql_rq4_jsonschema.template_library
WHERE JSON_EXISTS(schema_doc, 'strict $.properties."试验条件" ? (@.properties."氯离子浓度".type == "number" && @.properties."测试温度".type == "number")' FALSE ON ERROR)
   OR JSON_EXISTS(schema_doc, 'strict $.properties."处理工艺及测试条件" ? (@.properties."氯离子浓度".type == "number" && @.properties."测试温度".type == "number")' FALSE ON ERROR);

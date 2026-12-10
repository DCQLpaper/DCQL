SELECT template_id, schema_doc
FROM dcql_rq4_jsonschema.template_library
WHERE JSON_EXISTS(schema_doc, 'strict $.properties."原料信息" ? (@.properties."数均分子量".type == "number" && @.properties."重均分子量".type == "number" && @.properties."熔体指数".type == "number")' FALSE ON ERROR);

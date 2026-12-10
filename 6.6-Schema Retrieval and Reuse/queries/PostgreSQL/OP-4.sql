SELECT template_id, schema_doc
FROM dcql_rq4_jsonschema.template_library
WHERE JSON_EXISTS(schema_doc, 'strict $.properties."加工成型工艺".items.properties."注射成型".properties."加工参数" ? (@.properties."保压压力".type == "number" && @.properties."模具温度".type == "number")' FALSE ON ERROR)
   OR JSON_EXISTS(schema_doc, 'strict $.properties."高分子材料成型工艺".items.properties."注塑成型".properties."加工参数" ? (@.properties."保压压力".type == "number" && @.properties."模具温度".type == "number")' FALSE ON ERROR);

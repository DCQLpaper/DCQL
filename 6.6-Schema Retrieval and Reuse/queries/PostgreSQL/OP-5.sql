SELECT template_id, schema_doc
FROM dcql_rq4_jsonschema.template_library
WHERE JSON_EXISTS(schema_doc, 'strict $.** ? (@.properties."玻璃化转变温度".type == "number")' FALSE ON ERROR)
   OR JSON_EXISTS(schema_doc, 'strict $.** ? (@.properties."玻璃化转变温度Tg".type == "number")' FALSE ON ERROR);

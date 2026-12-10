SELECT template_id, schema_doc
FROM dcql_rq4_jsonschema.template_library
WHERE JSON_EXISTS(schema_doc, 'strict $.** ? (@.properties."Cr".type == "number")' FALSE ON ERROR)
  AND JSON_EXISTS(schema_doc, 'strict $.** ? (@.properties."Ni".type == "number")' FALSE ON ERROR);

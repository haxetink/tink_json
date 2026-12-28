package tink.json.schema;

#if !macro
/**
  Like `SchemaWriter`, but describes what `tink.Json.parse` accepts rather than
  what `tink.Json.stringify` produces: `@:jsonParse` rules apply and fields with
  `@:default` are optional.
**/
@:genericBuild(tink.json.schema.SchemaWriter.buildParser())
class ParserSchemaWriter<T> {}
#end

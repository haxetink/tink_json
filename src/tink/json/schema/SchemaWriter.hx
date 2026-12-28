package tink.json.schema;

using tink.CoreApi;

#if !macro
@:genericBuild(tink.json.schema.SchemaWriter.build())
class SchemaWriter<T> {}

#else

import haxe.macro.Expr;
import haxe.macro.Type;
import tink.typecrawler.Crawler;
import tink.typecrawler.Generator;
import tink.json.macros.GenSchemaWriter;
import tink.macro.BuildCache;

using tink.MacroApi;

class SchemaWriter {

  static public function build(?type, ?pos):Type
    return make('tink.json.schema.SchemaWriter', Write);

  static public function buildParser(?type, ?pos):Type
    return make('tink.json.schema.ParserSchemaWriter', Read);

  static function make(name:String, direction:SchemaDirection):Type
    return BuildCache.getType(name, (ctx:BuildContext) -> {
      final name = ctx.name;

      final cl = macro class $name {
        final defs = new Map<String, tink.json.schema.Schema.SchemaType>();
        public function new() {}
      }

      final ret = Crawler.crawl(ctx.type, ctx.pos, crawler -> (new GenSchemaWriter(crawler, direction):Generator));

      cl.fields = cl.fields.concat(ret.fields);

      function add(t:TypeDefinition)
        cl.fields = cl.fields.concat(t.fields);

      add(macro class {
        public function write():tink.json.schema.Schema {
          return { root: ${ret.expr}, defs: this.defs };
        }
      });

      return cl;
    }, @:privateAccess tink.json.macros.Macro.normalize);
}

#end

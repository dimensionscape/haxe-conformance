import haxe.macro.Context;
import haxe.macro.Expr;
import haxe.macro.Type;

class MPROP {
	static function show(f:ClassField):String
		return f.name + (f.isPublic ? "+" : "-")
			+ [for (m in f.meta.get()) " @" + m.name + "(" + [for (p in m.params) haxe.macro.ExprTools.toString(p)].join(",") + ")"].join("");

	/** Every class of module P but P itself, field by field. */
	public static function init() Context.onAfterTyping(types -> for (t in types) {
		var c = switch t { case TClassDecl(c): c.get(); case _: null; }
		if (c == null || c.module != "P" || c.name == "P") continue;
		Sys.println(c.name);
		for (f in c.fields.get()) Sys.println("  " + show(f));
		for (f in c.statics.get()) Sys.println("  static " + show(f));
	});

	#if macro
	static function plus(c:TypeDefinition):Array<Field> return Context.getBuildFields().concat(c.fields);

	public static function first():Array<Field> return plus(macro class {
		@:deprecated("one") public var a(get, never):Int;
		function get_a() return 1;
	});
	public static function mistyped():Array<Field> return plus(macro class {
		@:deprecated("two") public var b(get, never):Int;
		function get_b():String return "x";
	});
	public static function missing():Array<Field> return plus(macro class {
		@:deprecated("two") public var b(get, never):Int;
	});

	public static function resources() {
		Context.addResource("mb", haxe.io.Bytes.ofHex("00ff80"));
		Context.addResource("ma", haxe.io.Bytes.ofString("text"));
		for (n => b in Context.getResources()) Sys.println(n + "=" + b.toHex());
	}
	#end
}

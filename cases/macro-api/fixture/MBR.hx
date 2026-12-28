#if macro
import haxe.macro.Context;
import haxe.macro.Expr;

class MBR {
	static function show(tag:String) {
		var c = Context.getLocalClass().get();
		Sys.println(tag + " " + c.name + " fields=" + c.fields.get().map(f -> f.name) + " statics=" + c.statics.get().map(f -> f.name) + " ctor=" + (c.constructor != null)
			+ " build=" + Context.getBuildFields().map(f -> f.name));
	}

	public static function see(tag:String):Array<Field> {
		show(tag);
		return null;
	}

	public static function add(tag:String):Array<Field> {
		show(tag);
		return Context.getBuildFields().concat([{name: "x_" + tag, pos: Context.currentPos(), access: [APublic], kind: FVar(macro:Int)}]);
	}

	public static function drop(tag:String, name:String):Array<Field> {
		show(tag);
		return Context.getBuildFields().filter(f -> f.name != name);
	}

	// asks for another class from inside a class's own build
	public static function reach(tag:String, t:String):Array<Field> {
		show(tag);
		switch (Context.getType(t)) {
			case TInst(_.get() => k, _): Sys.println("  reached " + k.name + " fields=" + k.fields.get().map(f -> f.name) + " ctor=" + (k.constructor != null));
			case _:
		}
		Sys.println(tag + " end");
		return null;
	}

	public static function nullKind():Array<Field> {
		var f = {expr: EFunction(null, {args: [], ret: null, expr: macro return 3, params: []}), pos: Context.currentPos()};
		return Context.getBuildFields().concat([{name: "z", access: [APublic, AStatic], pos: Context.currentPos(), kind: FVar(null, f)}]);
	}
}
#end

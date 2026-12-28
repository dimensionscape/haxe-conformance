import haxe.macro.Context;
class MEX {
	public static macro function exprs(of:String):Array<haxe.macro.Expr.Field> {
		var pos = Context.currentPos();
		function say(what:String, f:haxe.macro.Type.ClassField) try {
			var e = f.expr();
			Context.warning(what + " " + f.name + " " + (e == null ? "none" : e.expr.getName()), pos);
		} catch (e:Dynamic) Context.warning("caught " + what + " " + f.name, pos);
		switch (Context.getType(of)) {
			case TInst(r, _):
				var c = r.get();
				if (c.constructor != null) say("new", c.constructor.get());
				for (f in c.statics.get()) say("static", f);
			case TAbstract(r, _):
				var a = r.get();
				for (o in a.binops) say("binop", o.field);
				for (o in a.unops) say("unop", o.field);
				for (o in a.from) if (o.field != null) say("from", o.field);
				for (o in a.array) say("array", o);
			case _:
		}
		return null;
	}
	public static macro function auto():Array<haxe.macro.Expr.Field> {
		var c = Context.getLocalClass().get();
		Context.warning("auto " + c.name, c.pos);
		return null;
	}
}

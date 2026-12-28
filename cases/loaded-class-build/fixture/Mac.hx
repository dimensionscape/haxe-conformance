class Mac {
	public static function same():Array<haxe.macro.Expr.Field> return haxe.macro.Context.getBuildFields();
	public static function add():Array<haxe.macro.Expr.Field> {
		var f = haxe.macro.Context.getBuildFields();
		for (g in (macro class { var zz:Nowhere; public var after:Int; }).fields) f.push(g);
		return f;
	}
}

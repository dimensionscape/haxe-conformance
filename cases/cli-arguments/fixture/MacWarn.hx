// `@:enum abstract` is deprecated, which the macro context reports where it types this module.
@:enum abstract MacEnum(Int) {
	var A = 1;
}

class MacWarn {
	@:deprecated public static function dep() {}

	public static macro function m():haxe.macro.Expr {
		dep();
		return macro 1;
	}
}

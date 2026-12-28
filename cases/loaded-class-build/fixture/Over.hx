extern class Over {
	function new():Void;
	overload function f(a:Int):Int;
	overload function f(a:Nowhere):Int;
	overload function f(a:Bool):Int;
}

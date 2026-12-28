package mbr;
abstract Z(Int) {
	@:op(A + B) static function add(a:Z, b:Z):Z return a;
	@:op(-A) function neg():Z return abstract;
	@:from static function ofString(s:String):Z return cast 1;
	@:arrayAccess function get(i:Int):Int return i;
}

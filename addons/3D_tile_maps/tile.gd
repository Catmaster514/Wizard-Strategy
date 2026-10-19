class_name tile3D

var x
var y




func  _init(tileX:int, tileY:int) -> void:
	x = tileX
	y = tileY
	
func _to_string() -> String:
	return "[" + str(x) +", " + str(y) +"]"

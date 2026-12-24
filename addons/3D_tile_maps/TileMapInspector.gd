extends EditorInspectorPlugin

const TILE_MAP_BUTTONS = preload("uid://csf47rgu8jj2")

var length : int
var width : int


func _can_handle(object: Object) -> bool:
	if object is TileMap3D:
		return true
	return false

func _parse_begin(object: Object) -> void:
	length = object.length
	width = object.width
	

func _parse_property(object: Object, type: Variant.Type, name: String,
	hint_type: PropertyHint, hint_string: String, usage_flags: int, wide: bool) -> bool:
		if name == "changeTile":
			add_property_editor(name, tileMapButtons.new(length,width), true, "")
		
		return false

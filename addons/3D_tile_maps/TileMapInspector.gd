extends EditorInspectorPlugin


func _can_handle(object: Object) -> bool:
	if object is TileMap3D:
		return true
	return false

func _parse_begin(object: Object) -> void:
	var button := Button.new()
	button.text = "example text"
	
	add_custom_control(button)

func _parse_property(object: Object, type: Variant.Type, name: String,
	hint_type: PropertyHint, hint_string: String, usage_flags: int, wide: bool) -> bool:
		if name == "length":
			var label = Label.new()
			label.text = "length text"
			add_custom_control(label)
		
		return false

extends EditorProperty

signal updateColor(color:Color)

func _update_property() -> void:
	updateColor.emit(get_edited_object().tileAtlas.tileDataList[get_edited_object().currentTile].color)

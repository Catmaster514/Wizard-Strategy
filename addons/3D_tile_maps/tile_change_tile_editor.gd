extends EditorProperty

const TileMapButtons = preload("uid://banh7j3pu3g6s")




func _init(length:int, width:int) -> void:
	var tileMapButtons = TileMapButtons.new(length,width)
	tileMapButtons.currentColor = Color.SADDLE_BROWN
	add_child(tileMapButtons)
	tileMapButtons.change_tile.connect(_emit_changed_tile)

func _emit_changed_tile(index:Vector2i):
	emit_changed(get_edited_property(), index)

@tool
extends EditorProperty

const TileMapButtons = preload("uid://banh7j3pu3g6s")


var tileMapButtons : TileMapButtons

func _init(length:int, width:int, tileAtlas : TileAtlas3D) -> void:
	tileMapButtons = TileMapButtons.new(length,width, tileAtlas)
	
	add_child(tileMapButtons)
	tileMapButtons.change_tile.connect(_emit_changed_tile)

func _emit_changed_tile(index:Vector2i):
	emit_changed(get_edited_property(), index)

func setMapColor(color : Color):
	tileMapButtons.currentColor = color

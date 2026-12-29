@tool
extends EditorInspectorPlugin


const TileChangeTileEditor = preload("uid://cb6uslthjlgmn")
const CurrentTileEditor = preload("uid://bn12te2f86qpc")

var length : int
var width : int

var tileChangeEditor : TileChangeTileEditor
var currentTileEditor : CurrentTileEditor

func _can_handle(object: Object) -> bool:
	if object is TileMap3D:
		return true
	return false

func _parse_begin(object: Object) -> void:
	length = object.length
	width = object.width
	
	tileChangeEditor = TileChangeTileEditor.new(length,width,object.tileAtlas)
	currentTileEditor = CurrentTileEditor.new()
	currentTileEditor.updateColor.connect(tileChangeEditor.setMapColor)
	

func _parse_property(object: Object, type: Variant.Type, name: String,
	hint_type: PropertyHint, hint_string: String, usage_flags: int, wide: bool) -> bool:
		if name == "changeTile":
			add_property_editor(name, tileChangeEditor, true)
		elif name == "currentTile":
			add_property_editor(name, currentTileEditor)
		
		return false

@tool
extends EditorPlugin

const TileMapInspector = preload("uid://c2y6hfw0glxtq")
var tile_map_inspector : TileMapInspector

func _enter_tree() -> void:
	# Initialization of the plugin goes here.
	tile_map_inspector = TileMapInspector.new()
	add_inspector_plugin(tile_map_inspector)
	


func _exit_tree() -> void:
	# Clean-up of the plugin goes here.
	if tile_map_inspector:
		remove_inspector_plugin(tile_map_inspector)
	

@tool

@icon("res://addons/3D_tile_maps/TileMap3D.png")



class_name TileMap3D
extends Node3D
## WORDS
##
## smaller words

@export_range(1,10,1, "or_greater") var length:int = 10:
	get:
		return length
	set(value): 
		updateTileList()
@export_range(1,10,1, "or_greater") var width:int = 10:
	get:
		return width
	set(value): 
		updateTileList()

var tilelist = []

func _init() -> void:
	buildTileList(length, width)

func _ready() -> void:
	print(tilelist)


#completly resets the tile map with the base tile information
func buildTileList(mapLength:int, mapWidth:int):
	for y in mapLength:
		var row = []
		for x in mapWidth:
			var tile = tile3D.new(x, y)
			row.append(tile)
		tilelist.append(row)

#adds or removes tiles based off of updated width or height
func updateTileList():
	pass

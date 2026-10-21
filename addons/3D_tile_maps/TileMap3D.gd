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
		var change = value - length
		updateTileList(change, 0)
		length = value
		textTileMap()
@export_range(1,10,1, "or_greater") var width:int = 10:
	get:
		return width
	set(value): 
		var change = value - width
		updateTileList(0, change)
		width = value
		textTileMap()
@export_range(1,10,1.0, "or_greater") var tileSize :float = 1.0:
	get:
		return tileSize
	set(value): 
		tileSize = value
		#updateTileList()

var tilelist = []

func _init() -> void:
	var number = 0
	for i in 1:
		number += 1
	print(number)
	buildTileList()
	

func _ready() -> void:
	textTileMap()


#func baseVertexList():
	

#completly resets the tile map with the base tile information
func buildTileList():
	for y in length:
		var row = []
		for x in width:
			var tile = tile3D.new(x, y)
			row.append(tile)
		tilelist.append(row)

#adds or removes tiles based off of updated width or height
func updateTileList(lengthChange:int, widthChange:int):
	if lengthChange > 0:
		for y in lengthChange:
			var row = []
			for x in width:
				var tile = tile3D.new(x, length + y)
				row.append(tile)
			tilelist.append(row)
	elif lengthChange < 0:
		tilelist.resize(length + lengthChange)
	if widthChange > 0:
		for y in length:
			for x in widthChange:
				var tile = tile3D.new(width + x, y)
				tilelist[y].append(tile)
	elif widthChange < 0:
		for y in length:
			tilelist[y].resize(width + widthChange)
	

func textTileMap():
	for y in length:
		print(tilelist[y])

@tool

@icon("res://addons/3D_tile_maps/TileMap3D.png")



class_name TileMap3D
extends Node3D
## WORDS
##
## smaller words

var vertexes = []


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
	buildTileList()
	

func _ready() -> void:
	textTileMap()


func createTileGeometry():
	
	for i in tilelist:
		var size = i.size()
		for s in size:
			var tile = i[s]
			add_child(tile)

#completlz resets the tile map with the base tile information
func buildTileList():
	for z in length:
		var row = []
		for x in width:
			var tile = tile3D.new(Vector2(x,z))
			row.append(tile)
		tilelist.append(row)
		
	createTileGeometry()

#adds or removes tiles based off of updated width or height
func updateTileList(lengthChange:int, widthChange:int):
	for i in get_children():
		i.free()
	if lengthChange > 0:
		for z in lengthChange:
			var row = []
			for x in width:
				var tile = tile3D.new()
				row.append(tile)
			tilelist.append(row)
	elif lengthChange < 0:
		tilelist.resize(length + lengthChange)
	if widthChange > 0:
		for z in length:
			for x in widthChange:
				var tile = tile3D.new()
				tilelist[z].append(tile)
	elif widthChange < 0:
		for z in length:
			tilelist[z].resize(width + widthChange)
			
	createTileGeometry()
	

func textTileMap():
	for z in length:
		print(tilelist[z])

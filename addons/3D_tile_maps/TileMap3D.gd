@tool

@icon("res://addons/3D_tile_maps/TileMap3D.png")




class_name TileMap3D
extends Node3D
## WORDS
##
## smaller words

var vertexes = []
@export var rebuildOffAtlas = false :
	set(value): setTilesToAtlas()
#these export vars will run methods to change the tileMap live in the editor by adding new objects
@export_range(1,10,1, "or_greater") var length:int = 10:
	get:
		return length
	set(value): 
		var change = value - length
		updateTileList(change, 0)
		length = value
		updateAtlas()
@export_range(1,10,1, "or_greater") var width:int = 10:
	get:
		return width
	set(value): 
		var change = value - width
		updateTileList(0, change)
		width = value
		updateAtlas()
@export_range(1,10,1.0, "or_greater") var tileSize :float = 1.0:
	get:
		return tileSize
	set(value): 
		tileSize = value
		#updateTileList()

@export var tileAtlas : TileAtlas3D = TileAtlas3D.new() :
	set(value):
		tileAtlas = value
		if tileAtlas != null:
			if tileAtlas.tileList.size() == 0: 
				updateAtlas()
			else:
				lockAtlas = true
				if tileAtlas.length != length : length = tileAtlas.length
				if tileAtlas.width != width : width = tileAtlas.width
				setTilesToAtlas()
				lockAtlas = false
#when setting the atlas this is set to true so nothing can change it while it is setting the tilelist to match the atlas
var lockAtlas := false

const BRAZIER_CUBE = preload("uid://3ecehtfgdb3i")
const TUNGSTEN_TILE_CUBE = preload("uid://dcp6xcoftla1e")

@export var currentTile : int = 0
@export var changeTile:Vector2:
	get: return Vector2.ZERO
	set(value):
		var tile:tile3D = getTile(value.x, value.y)
		tile.setResource(tileAtlas.tileDataList[currentTile])
		updateAtlas()


var tilelist = []

func _init() -> void:
	
	if tileAtlas.tileList.size() == length * width:
		setTilesToAtlas()
	else: buildTileList()

func _ready() -> void:
	setTilesToAtlas()



func createTileGeometry():
	for i in tilelist:
		var size = i.size()
		for s in size:
			add_child(i[s])

#completes resets the tile map with the base tile information
#This will free any tile3D which are children of this, so dont add extra tiles as children unless you want them deleted
#When ran with true it will not set the atlas to the fresh tiles, usefull if you want to rebuild before setting to the current atlas
func buildTileList(overideUpdateAtlas := false):
	tilelist = []
	for i in get_children():
		if i is tile3D : i.free()
	for z in length:
		var row = []
		for x in width:
			var tile = tile3D.new(tileAtlas.tileDataList[0],Vector2(x,z))
			row.append(tile)
		tilelist.append(row)
	
	if !overideUpdateAtlas : updateAtlas()
	createTileGeometry()

#adds or removes tiles based off of updated width or height
#removes the child objects from memory first then it 
func updateTileList(lengthChange:int, widthChange:int):
	if widthChange > 0:
		for z in length:
			for x in widthChange:
				var tile = tile3D.new(tileAtlas.tileDataList[0],Vector2i(tilelist[z].size(),z))
				tilelist[z].append(tile)
				add_child(tile)
	elif widthChange < 0:
		for z in length:
			freeTiles(widthChange,z)
			tilelist[z].resize(width + widthChange)
	
	if lengthChange > 0:
		for z in lengthChange:
			var row = []
			for x in width:
				var tile = tile3D.new(tileAtlas.tileDataList[0],Vector2i(x,(tilelist.size())))
				add_child(tile)
				row.append(tile)
			tilelist.append(row)
	elif lengthChange < 0:
		freeRow(lengthChange)
		tilelist.resize(length + lengthChange)

#it is very important to run this method after anything changes the tile list so that the changes will be saved to the resource
func updateAtlas():
	#skips the code if lockAtlas is true to prevent the atlas being changed while it is setting the tileList
	if lockAtlas : 
		return
	tileAtlas.tileList = []
	
	tileAtlas.length = length
	tileAtlas.width = width
	for z in length:
		for x in width:
			#creates a list of each tiles index in the data list (each tiles resource) so it can be searched through at later times
			#This list on the resource serves as a way to save the pattern to the resource on a file
			var tileIndex = tileAtlas.tileDataList.find(tilelist[z][x].tileData)
			tileAtlas.tileList.append(tileIndex)

func setTilesToAtlas():
	#i is position in tileAtlas 
	buildTileList(true)
	var i = 0
	for z in length:
		for x in width:
			tilelist[z][x].setResource(tileAtlas.tileDataList[tileAtlas.tileList[i]])
			i += 1
#two functions to more easily free children inside the bounds of the tileset
func freeTiles(numberRemoved:int, z:int):
	numberRemoved = abs(numberRemoved)
	for x in numberRemoved:
		var endTile:int = tilelist[z].size() - (x + 1)
		var child = tilelist[z][endTile]
		
		if child != null: 
			child.free()
		else: print("Error child at " + str(child) + " does not exist")
func freeRow(numberRemoved:int):
	numberRemoved = abs(numberRemoved)
	for z in numberRemoved:
		var rowNumber = tilelist.size() - (z + 1)
		for x in width:
			var child = tilelist[rowNumber][x]
			
			if child != null: child.free()
			else: print("Error child at " + str(child) + " does not exist")

#returns a tile object at that index in the tile set
#cleaner than .tileList[y][x] and safe if it exceeds the bounds
func getTile(x:int, y:int):
	if y > tilelist.size() - 1: 
		print("Error tile length to large for array")
		return tilelist[0][0]
	elif  x > tilelist[y].size() - 1: 
		print("Error tile width to large for array")
		return tilelist[0][0]
	return tilelist[y][x]

@tool
#this resource is designed to store all individual tile resources so that they can be used as a palate.
class_name TileAtlas3D
extends Resource

@export var tileDataList : Array
@export var tileList : Array

@export var length:int = 10
@export var width:int = 10


const TUNGSTEN_CUBE = preload("uid://ehlf876200je")

func _init() -> void:
	addTile = TUNGSTEN_CUBE

@export var addTile : Tile3DInfo :
	set(value):
		tileDataList.append(value) 
		

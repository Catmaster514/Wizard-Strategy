@tool
#this resource is designed to store all individual tile resources so that they can be used as a palate.
class_name tileAtlas3D
extends Resource

@export var tileDataList : Array
@export var tileList : Array

const TUNGSTEN_CUBE = preload("uid://ehlf876200je")

func _init() -> void:
	addTile = TUNGSTEN_CUBE

@export var addTile : Tile3DInfo :
	set(value):
		tileDataList.append(value) 
		

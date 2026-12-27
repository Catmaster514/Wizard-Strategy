@tool
#this resource is designed to store all individual tile resources so that they can be used as a palate.
class_name tileAtlus3D
extends Resource

var tileDataList : Array
var tileList : Array

const TUNGSTEN_CUBE = preload("uid://ehlf876200je")

func _init() -> void:
	addTile = TUNGSTEN_CUBE

@export var addTile : Tile3DInfo :
	set(value):
		tileDataList.append(value) 
		

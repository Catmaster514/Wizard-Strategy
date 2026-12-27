@tool
#this resource is designed to store all individual tile resources so that they can be used as a palate.
class_name tileAtlus3D
extends Resource

var tileDataList : Array
var tileList : Array

@export var addTile : Tile3DInfo :
	set(value):
		tileDataList.append(value) 

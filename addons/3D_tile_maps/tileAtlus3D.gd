@tool

class_name tileAtlus3D
extends Resource

@export var baseHeight:float = 1.0
@export var length:float = 1.0
@export var width:float = 1.0


@export var textureX:float = 2.0
@export var textureY:float = 2.0

@export var material:StandardMaterial3D

func getTileUVCordinates(index:Vector2):
	#contains four values, goes bottom left -> bottom right -> top right -> top left
	var CoordinateList:PackedVector2Array = []
	
	#Position is based off a fraction made up of your index which is the place in the tile sets
	#Divided by The whole size so the fraction represents the bottom left verticy on the uv map
	var basePosition:Vector2 = index / Vector2(textureX , textureY)
	var positionMod:Vector2 = Vector2.ONE / Vector2(textureX , textureY)
	
	CoordinateList.append(basePosition)
	CoordinateList.append(basePosition + (positionMod * Vector2(0,1)))
	
	CoordinateList.append(basePosition + (positionMod * Vector2(1,1)))
	CoordinateList.append(basePosition + (positionMod * Vector2(1,0)))
	
	
	
	
	
	
	
	
	return CoordinateList

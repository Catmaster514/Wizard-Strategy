@tool

class_name tile3D
extends MeshInstance3D
const TUNGSTEN_CUBE = preload("uid://ehlf876200je")



#front is positive side along the x-axis
enum side {Front, Back, Left, Right, Bottom, Top}



var index:Vector2i = Vector2i.ZERO
@export var length = 1.0
@export var width = 1.0

@export var tileData:Tile3DInfo = Tile3DInfo.new():
	set(value):
		setMesh(value.mesh)
		
		tileData = value

#when initilizing a tile it will get placed at a relative position based off of its index(position in the map) 
#then it will multipy by the size so if using models larger than 1 meter it will not clip them
#(size needs to be manually set in the map)
func _init(Index := Vector2i(0,0), TileInfo := TUNGSTEN_CUBE ,Length:float = 1.0, Width:float = 1.0) -> void:
	length = Length
	width = Width
	index = Index
	tileData = TileInfo
	
	position = Vector3(index.x * width, 0, index.y * length)
	
	

func _to_string() -> String:
	return "[" + str(position.x) +", " + str(position.z) +"]"

func _ready() -> void:
	pass

func setMesh(newMesh:Mesh):
	self.mesh = newMesh

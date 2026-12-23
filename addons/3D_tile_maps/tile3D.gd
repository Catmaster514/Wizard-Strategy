@tool

class_name tile3D
extends MeshInstance3D
const TUNGSTEN_TILE_CUBE = preload("uid://dcp6xcoftla1e")



#front is positive side along the x-axis
enum side {Front, Back, Left, Right, Bottom, Top}



var index:Vector2i = Vector2i.ZERO
@export var length = 1.0
@export var width = 1.0


func _init(Index = Vector2i(0,0), Length:float = 1.0, Width:float = 1.0) -> void:
	length = Length
	width = Width
	index = Index
	
	position = Vector3(index.x * width, 0, index.y * length)
	
	self.name = (str(index.x) + "," + str(index.y))
	print(name)
	self.mesh = TUNGSTEN_TILE_CUBE
	
	createCollision()

func _to_string() -> String:
	return "[" + str(position.x) +", " + str(position.z) +"]"

func _ready() -> void:
	pass

func setMesh(newMesh:ArrayMesh):
	self.mesh = newMesh

func cursor_entered():
	print("cursor entered")

func createCollision():
	var collision:StaticBody3D = StaticBody3D.new()
	var collisionShape:CollisionShape3D = CollisionShape3D.new()
	var tileShape:BoxShape3D = BoxShape3D.new()
		
	collision.mouse_entered.connect(cursor_entered)
	collisionShape.shape = tileShape
	
	collision.add_child(collisionShape)
	add_child(collision)
	

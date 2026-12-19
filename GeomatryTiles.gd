@tool

class_name geomatryTile3D
extends Node3D

#front is positive side along the x-axis
enum side {Front, Back, Left, Right, Bottom, Top}

@export var testTileSet:tileAtlus3D = tileAtlus3D.new()

@export var rebuildGeometry = false:
	set(value): createMesh()

var index = [1,1]
@export var height = 1.0:
	set(value): 
		height = value
		createMesh()
@export var length = 1.0:
	set(value): 
		length = value
		createMesh()
@export var width = 1.0:
	set(value): 
		width = value
		createMesh()


#Input the enum into the for the sides uv coordinates
##var uvCordinates:PackedVector2Array = [Vector]

#vp stands for vertex positions
var vp = []


func _init(Height:float = 1.0, Length:float = 1.0, Width:float = 1.0, Index = Vector2(0,0)) -> void:
	height = Height
	length = Length
	width = Width
	index = Index
	
	position = Vector3(index.x * width, 0, index.y * length)
	
	

func _to_string() -> String:
	return "[" + str(position.x) +", " + str(position.z) +"]"

func createMesh():
	for i in get_children():
		i.free()
	
	generateVertexPositions()
	
	addSide(vp[0], vp[1], vp[2], vp[3], side.Front)
	addSide(vp[7], vp[6], vp[5], vp[4], side.Back)
	addSide(vp[0], vp[3], vp[7], vp[4], side.Left)
	addSide(vp[1], vp[5], vp[6], vp[2], side.Right)
	addSide(vp[4], vp[5], vp[1], vp[0], side.Bottom)
	addSide(vp[3], vp[2], vp[6], vp[7], side.Top)

#array is 4 entrys long, the points are made 234, 412
#makes a child with a plane mesh, with a name of 
func addSide(p1:Vector3,p2:Vector3, p3:Vector3, p4:Vector3, sideName:side):
	var sideObject = MeshInstance3D.new()
	var st = SurfaceTool.new() 
	var coordinates:PackedVector3Array = [p1,p2,p3,p4]
	var uvCoordinates = testTileSet.getTileUVCordinates(Vector2(0,1))
	
	coordinates.append_array([coordinates[3], coordinates[0], coordinates[1]])
	coordinates.remove_at(0)
	uvCoordinates.append_array([coordinates[0], coordinates[1]])
	
	
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for i in coordinates.size():
		print(i)
		st.set_uv(uvCoordinates[i])
		st.add_vertex(coordinates[i])
	
	st.generate_normals()
	
	sideObject.mesh = st.commit()
	
	sideObject.mesh.surface_set_material(0, testTileSet.material)
	
	sideObject.name = str(sideName)
	add_child(sideObject)


#creates 8 points each 50 percent of the Width, Length, and, Height, so the cube is centered when created.
func generateVertexPositions():
	var baseVertex = Vector3(width/2.0, height/2.0, length/2.0)
	vp = []
	
	vp.append(baseVertex)
	vp.append(baseVertex * Vector3(1,-1,1))
	vp.append(baseVertex * Vector3(-1,-1,1))
	vp.append(baseVertex * Vector3(-1,1,1))
	
	var vpInstances = vp.duplicate()
	for i in vpInstances:
		vp.append(i * Vector3(1,1,-1))

func _ready() -> void:
	createMesh()

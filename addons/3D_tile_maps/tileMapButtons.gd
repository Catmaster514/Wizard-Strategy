@tool

class_name TileMapButtons
extends GridContainer

signal change_tile(tileIndex:Vector2i)

var length : int
var width : int
var tileSize : int

var currentColor := Color.WHITE
var parentAtlas : TileAtlas3D

@export var rebuildTiles = false:
	set(value):
		generateButtonGrid()


func _init(Length : int, Width : int, tileAtlus : TileAtlas3D,TileSize:int = 20) -> void:
	length = Length
	width = Width
	tileSize = TileSize
	parentAtlas = tileAtlus

	add_theme_constant_override("h_separation", 0)
	add_theme_constant_override("v_separation", 0)
	
	generateButtonGrid()
	

func generateButtonGrid():
	for i in get_children():
		if i is Button: i.free()
	
	columns = width
	var numButtons = length * width
	for i in numButtons:
		var button = Button.new()
		
		var y:int = i / columns
		var x:int = i - y * columns
		
		#color found in the resource of the particular tile in the atlas at the point in the array
		currentColor = parentAtlas.tileDataList[parentAtlas.tileList[i]].color

		#These signals are sent so that all forms of interacting with the ui buttons will be painted if your mouse is pressed
		#catches all times when your mouse would interact with a button
		button.mouse_entered.connect(_button_hovered.bind(Vector2i(x,y), button))
		button.mouse_exited.connect(_button_hovered.bind(Vector2i(x,y), button))
		button.pressed.connect(_button_pressed.bind(Vector2i(x,y), button))
		
		#Visuals for button
		button.size = Vector2(tileSize,tileSize)
		button.add_theme_stylebox_override("normal", tileButtonStyleBox(currentColor))
		
		add_child(button)

func _button_pressed(index : Vector2i, button:Button) -> void:
	button.add_theme_stylebox_override("normal", tileButtonStyleBox(currentColor))
	change_tile.emit(index)

func _button_hovered(index : Vector2i, button:Button) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		button.add_theme_stylebox_override("normal", tileButtonStyleBox(currentColor))
		change_tile.emit(index)

func tileButtonStyleBox(color:Color):
	var styleBox = StyleBoxFlat.new()
	styleBox.border_color = currentColor
	styleBox.bg_color = currentColor
	styleBox.border_width_top = 16
	styleBox.border_width_left = 16
	return styleBox

@tool

class_name tileMapButtons
extends GridContainer

signal change_tile(tileIndex:Vector2i)

var length : int
var width : int
var tileSize : int

@export var rebuildTiles = false:
	set(value):
		generateButtonGrid()


func _init(Length:int = 10, Width:int = 10, TileSize:int = 20) -> void:
	length = Length
	width = Width
	tileSize = TileSize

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
		var insideColor = ColorRect.new()
		
		var y:int = i / columns
		var x:int = i - y * columns
		insideColor.color = Color.ANTIQUE_WHITE
		
		insideColor.size = Vector2(tileSize,tileSize)
		
		button.size = Vector2(tileSize,tileSize)
		button.clip_contents = true
		#button.text = str(1)
		button.pressed.connect(_button_pressed.bind(Vector2i(x,y)))
		var styleBox = StyleBoxFlat.new()
		styleBox.border_color = Color.GREEN
		styleBox.bg_color = Color.GREEN
		styleBox.border_width_top = 16
		styleBox.border_width_left = 16
		button.add_theme_stylebox_override("normal", styleBox)
		#button.add_child(insideColor)
		add_child(button)

func _button_pressed(index : Vector2i) -> void:
	print(index)
	change_tile.emit(index)

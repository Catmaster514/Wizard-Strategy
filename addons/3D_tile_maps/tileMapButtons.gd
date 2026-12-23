@tool

class_name tileMapButtons
extends GridContainer

var length : int
var width : int
var tileSize : int

func _init(Length:int = 20, Width:int = 20, TileSize:int = 8) -> void:
	length = Length
	width = Width
	tileSize = TileSize

	add_theme_constant_override("h_separation", 0)
	add_theme_constant_override("v_separation", 0)
	
	generateButtonGrid()
	

func generateButtonGrid():
	
	columns = width
	var numButtons = length * width
	for i in numButtons:
		var button = Button.new()
		var colorBox = ColorRect.new()
		
		button.clip_contents = true
		button.size = Vector2(tileSize,tileSize)
		colorBox.size = Vector2(tileSize,tileSize)
		colorBox.color = Color.WHITE
		
		button.add_child(colorBox)
		add_child(button)
		

extends Node

@onready var EquationOneLabel: Label = $EquationOne
@onready var EquationTwoLabel: Label = $EquationTwo
@onready var TileCorrectSprite: Sprite2D = $TileCorrect
@onready var SlopeCorrectSprite: Sprite2D = $SlopeCorrect

var input: Vector2

func _ready() -> void:
	Globals.change_level.connect(adjust_labels)
	update_checks()

func _on_x_input_text_changed(new_text: String) -> void:
	input.x = float(new_text)
	Globals.update_inputted_point(input)
	update_checks()

func _on_y_input_text_changed(new_text: String) -> void:
	input.y = float(new_text)
	Globals.update_inputted_point(input)
	update_checks()

func update_checks():
	if input == Globals.correct_answer:
		SlopeCorrectSprite.texture = load("res://Assets/check.png")
	else:
		SlopeCorrectSprite.texture = load("res://Assets/x.png")
	if floor(input) == floor(Globals.correct_answer):
		TileCorrectSprite.texture = load("res://Assets/check.png")
	else:
		TileCorrectSprite.texture = load("res://Assets/x.png")
		
func adjust_labels(level: Level):
	update_checks()
	EquationOneLabel.text = "y = " + str(level.Slope1.y) + "/" + str(level.Slope1.x) + "x + " + str(level.YIntercept1)
	EquationTwoLabel.text = "y = " + str(level.Slope2.y) + "/" + str(level.Slope2.x) + "x + " + str(level.YIntercept2)
	

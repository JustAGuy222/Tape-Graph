extends Node

const SAVEFILE = "user://savefile.save"

signal change_level(level: Level)
signal slash_animation()
signal player_death()

var score: int = 0
var high_score: int = 0
var inputted_point: Vector2
var correct_answer: Vector2
var waiting_on_animation: bool
var is_player_dead: bool = false

func _ready() -> void:
	change_level.connect(on_level_changed)
	load_score()
	
func _process(delta: float) -> void:
	if score > high_score:
		high_score = score

func update_inputted_point(new_input: Vector2):
	inputted_point = new_input

func on_level_changed(level: Level):
	waiting_on_animation = false
	correct_answer = level.intercept_solution
	
func update_score(amount: int):
	score += amount

func game_over():
	is_player_dead = true
	print(is_player_dead)
	player_death.emit()
	
func player_revived():
	score = 0
	is_player_dead = false
	waiting_on_animation = false
	
func save_score():
	var file = FileAccess.open(SAVEFILE,FileAccess.WRITE)
	file.store_var(high_score)
	file.close()
	
func load_score():
	if FileAccess.file_exists(SAVEFILE):
		var file = FileAccess.open(SAVEFILE, FileAccess.READ)
		if file.get_length() > 0:
			high_score = file.get_var()
		file.close()

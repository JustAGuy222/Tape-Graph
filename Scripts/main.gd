extends Node2D

@onready var GameOver = $GameOverGUI
@export var TransitionScene: PackedScene
@export var Levels: Array[Level]

var current_level: Level

func _ready() -> void:
	var Transition = TransitionScene.instantiate()
	add_child(Transition)
	Transition.global_position = Vector2(-120, -80)
	Transition.get_child(0).play("Out")
	await Transition.get_child(0).animation_finished
	Transition.queue_free()
	
	Globals.player_death.connect(on_player_death)
	switch_level()

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("Slash"):
		if Globals.correct_answer == Globals.inputted_point and !Globals.waiting_on_animation and !Globals.is_player_dead:
			Globals.waiting_on_animation = true
			Globals.update_score(5)
			Globals.slash_animation.emit()
			await get_tree().create_timer(1.0).timeout
			switch_level()
			
func find_random_level(current_level: Level) -> Level:
	if Levels.size() > 1:
		var random_level: Level = current_level
		while random_level == current_level:
			random_level = Levels.pick_random()
		return random_level
	else:
		return Levels.get(0)
	
func switch_level():
	current_level = find_random_level(current_level)
	Globals.change_level.emit(current_level)
	
func on_player_death():
	Globals.save_score()
	await get_tree().create_timer(0.7).timeout
	GameOver.visible = true
	for child in GameOver.get_children():
		if child is not Timer:
			var tween = create_tween()
			child.modulate.a = 0.0
			tween.tween_property(child, "modulate:a", 1.0, 0.3)

extends Node2D

@onready var TransitionTimer: Timer = $TransitionTimer
@export var TransitionScene: PackedScene

func _on_play_button_pressed() -> void:
	var transition = TransitionScene.instantiate()
	add_child(transition)
	transition.global_position = Vector2(0,0)
	transition.get_child(0).play("In")
	TransitionTimer.start()


func _on_transition_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://main.tscn")

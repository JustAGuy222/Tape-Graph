extends Button

@onready var TransitionTimer: Timer = $"../TransitionTimer"
@export var TransitionScene: PackedScene

func _on_pressed() -> void:
	var transition = TransitionScene.instantiate()
	add_child(transition)
	transition.global_position = Vector2(-120, -60)
	transition.get_child(0).play("In")
	TransitionTimer.start()

func _on_transition_timer_timeout() -> void:
	Globals.player_revived()
	get_tree().change_scene_to_file("res://main.tscn")

extends Label


func _process(delta: float) -> void:
	text = "High Score: " + str(Globals.high_score)

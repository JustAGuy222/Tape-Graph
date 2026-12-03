extends TextureProgressBar

@onready var TimerObject: Timer = $Timer

@export var timer_time: float = 60.0

func _ready() -> void:
	Globals.change_level.connect(restart_timer)
	max_value = TimerObject.wait_time
	value = max_value
	TimerObject.wait_time = timer_time

func _process(delta: float) -> void:
	if !Globals.waiting_on_animation and !Globals.is_player_dead:
		value = TimerObject.time_left

func _on_timer_timeout() -> void:
	Globals.game_over()
	
func restart_timer(level: Level):
	TimerObject.stop()
	TimerObject.wait_time = timer_time
	TimerObject.start()

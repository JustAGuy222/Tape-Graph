extends TextureProgressBar

@onready var TimerObject: Timer = $Timer

@export var timer_time: float = 90.0

func _ready() -> void:
	Globals.change_level.connect(restart_timer)
	TimerObject.wait_time = timer_time
	max_value = timer_time
	value = max_value

func _process(delta: float) -> void:
	if !Globals.waiting_on_animation and !Globals.is_player_dead:
		value = TimerObject.time_left

func _on_timer_timeout() -> void:
	Globals.game_over()
	
func restart_timer(level: Level):
	TimerObject.stop()
	TimerObject.wait_time = timer_time
	TimerObject.start()

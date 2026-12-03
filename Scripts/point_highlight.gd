extends AnimatedSprite2D

@export var DeathParticles: PackedScene
@onready var Camera: Camera2D = $"../Camera2D"
@onready var SlashSprite: AnimatedSprite2D = $Slash
var starting_position: Vector2 = Vector2(-99.5, 38.5)

func _ready() -> void:
	SlashSprite.visible = false
	play("default")

func _process(delta: float) -> void:
	position = Vector2(starting_position.x + (floor(Globals.inputted_point.x) * 11), starting_position.y + (floor(Globals.inputted_point.y) * -11))
	if Globals.inputted_point.x > 7 or Globals.inputted_point.y > 7 or  Globals.inputted_point.x < 0 or Globals.inputted_point.y < 0:
		visible = false
	else:
		visible = true

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("Slash"):
		if Globals.correct_answer == Globals.inputted_point and !Globals.waiting_on_animation and !Globals.is_player_dead:
			spawn_death_particles()
			Camera.shake_camera(1, 5)
			SlashSprite.visible = true
			SlashSprite.play("default")
			await SlashSprite.animation_finished
			SlashSprite.visible = false

func spawn_death_particles():
	var DeathParticle = DeathParticles.instantiate()
	add_child(DeathParticle)
	await DeathParticle.finished
	DeathParticle.queue_free()

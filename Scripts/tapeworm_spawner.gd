extends Node2D

@export var TapewormScene: PackedScene

@export_group("First Worm")
@export var Worm1Length: float
@export var Slope1: Vector2
@export var YIntercept1: int

@export_group("Second Worm")
@export var Worm2Length: float
@export var Slope2: Vector2
@export var YIntercept2: int

var grid_tile_size: int = 11
var Tapeworm1Head
var Tapeworm2Head
var Tapeworm1Sprite
var Tapeworm2Sprite
var Tapeworm1HeadParticle: CPUParticles2D
var Tapeworm2HeadParticle: CPUParticles2D

func _ready() -> void:
	Globals.player_death.connect(on_player_death)
	Globals.change_level.connect(on_level_changed)
	Globals.slash_animation.connect(worm_death_animation)

func create_worms(WormSlope1: Vector2, WormSlope2: Vector2, WormIntercept1: int, WormIntercept2: int):
	var Tapeworm1 = TapewormScene.instantiate()
	Tapeworm1Sprite = Tapeworm1.get_child(0)
	Tapeworm1Head = Tapeworm1Sprite.get_child(0)
	Tapeworm1HeadParticle = Tapeworm1Head.get_child(0)
	add_child(Tapeworm1)
	if !WormIntercept1 == 0:
		Tapeworm1.position = Vector2(0, WormIntercept1 * -grid_tile_size)
	
	var Tapeworm2 = TapewormScene.instantiate()
	Tapeworm2Sprite = Tapeworm2.get_child(0)
	Tapeworm2Head = Tapeworm2Sprite.get_child(0)
	Tapeworm2HeadParticle = Tapeworm2Head.get_child(0)
	add_child(Tapeworm2)
	if !WormIntercept2 == 0:
		Tapeworm2.position = Vector2(0, WormIntercept2 * -grid_tile_size)
	
	var Tapeworm1GridSpace: Vector2 = Vector2(0, YIntercept1)
	var Tapeworm2GridSpace: Vector2 = Vector2(0, YIntercept2)
	
	for i in range(20):
		Tapeworm1GridSpace += WormSlope1
		Tapeworm2GridSpace += WormSlope2
	var Tapeworm1TargetPosition: Vector2 = Vector2(Tapeworm1GridSpace.y * grid_tile_size, Tapeworm1GridSpace.x * grid_tile_size)
	var Tapeworm2TargetPosition: Vector2 = Vector2(Tapeworm2GridSpace.y * grid_tile_size, Tapeworm2GridSpace.x * grid_tile_size)
	
	Tapeworm1Sprite.pivot_offset.x = Tapeworm1Sprite.size.x/2
	Tapeworm1Sprite.position.x = -Tapeworm1Sprite.size.x/2
	Tapeworm2Sprite.pivot_offset.x = Tapeworm2Sprite.size.x/2
	Tapeworm2Sprite.position.x = -Tapeworm2Sprite.size.x/2

	var Tapeworm1TargetAngle = (Tapeworm1TargetPosition - Tapeworm1.position).angle()
	var Tapeworm2TargetAngle = (Tapeworm2TargetPosition - Tapeworm2.position).angle()
	Tapeworm1Sprite.rotation = Tapeworm1TargetAngle
	Tapeworm2Sprite.rotation = Tapeworm2TargetAngle
	
	var tween1 = create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	var tween2 = create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	Tapeworm1Sprite.size.y = 0
	Tapeworm2Sprite.size.y = 0
	tween1.tween_property(Tapeworm1Sprite, "size", Vector2(5 ,Worm1Length), 1.0)
	tween2.tween_property(Tapeworm2Sprite, "size", Vector2(5 ,Worm2Length), 1.0)

func remove_all_worms():
	await get_tree().create_timer(3.0).timeout
	for child in get_children():
		child.queue_free()
		
func worm_death_animation():
	for child in get_children():
		if !child.get_child_count() == 0:
			child.get_child(0).texture = load("res://Assets/empty.png")
			child.get_child(0).get_child(0).texture = load("res://Assets/empty.png")
	Tapeworm1HeadParticle.emitting = true
	Tapeworm2HeadParticle.emitting = true
	await Tapeworm1HeadParticle.finished
	Tapeworm1HeadParticle.emitting = false
	Tapeworm2HeadParticle.emitting = false

func on_level_changed(level: Level):
	Slope1 = level.Slope1
	YIntercept1 = level.YIntercept1
	Slope2 = level.Slope2
	YIntercept2 = level.YIntercept2
	Worm1Length = level.Worm1Length
	Worm2Length = level.Worm2Length
	
	create_worms(Slope1, Slope2, YIntercept1, YIntercept2)

func on_player_death():
	var tween1 = create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	var tween2 = create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	tween1.tween_property(Tapeworm1Sprite, "size", Vector2(5, 200), 3.0)
	tween2.tween_property(Tapeworm2Sprite, "size", Vector2(5 ,200), 3.0)

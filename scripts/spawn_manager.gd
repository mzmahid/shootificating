extends Node

const ENEMY = preload("uid://q4xeigx52wgt")
const BIG_ENEMY = preload("uid://bjbn2kmatukqe")
@onready var player: CharacterBody2D = %player

var time: float = 2.0

func get_random_unit_circle(center: Vector2, min: float, max: float):
	var rand_angle = randf() * 2 * PI
	var direction = Vector2.UP.rotated(rand_angle)
	var dist = randf_range(min, max)
	return center + direction * dist
	
func spawn(type: PackedScene):
	var spawn_position = get_random_unit_circle(Vector2.ZERO, 1000, 1200)
	var enemy = type.instantiate()
	enemy.global_position = spawn_position
	get_tree().root.add_child(enemy)
	pass
	

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	time -= delta
	if(time <= 0):
		var count = randi_range(1, 2)
		var coung_big = randi_range(-3, 1)
		for i in range(count):
			spawn(ENEMY)
			pass
		if coung_big == 1:
			spawn(BIG_ENEMY)
			pass
		time = 2.0

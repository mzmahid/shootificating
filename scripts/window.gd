extends Area2D

@onready var player: CharacterBody2D = %player
const ENEMY = preload("uid://q4xeigx52wgt")
@export var _isopen: bool = false
@export var _difficulty: int = 0

func _spawn():
	var enemy = ENEMY.instantiate()
	enemy.global_position = global_position
	enemy._set_difficulty(_difficulty)
	get_tree().root.add_child(enemy)

extends Area2D

@onready var player: CharacterBody2D = %player
const ENEMY = preload("uid://q4xeigx52wgt")

func _spawn():
	var enemy = ENEMY.instantiate()
	enemy.global_position = global_position
	get_tree().root.add_child(enemy)

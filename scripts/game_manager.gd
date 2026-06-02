extends Node2D

const GAME_OVER = preload("uid://cb8fwhvn2l5qq")
var score: int = 0
@onready var camera: Camera2D

func _game_over():
	get_tree().change_scene_to_packed(GAME_OVER)	
func update_score_by(delta: int):
	score += delta

extends Node2D

const GAME_OVER = preload("uid://cb8fwhvn2l5qq")

func _game_over():
	get_tree().change_scene_to_packed(GAME_OVER)

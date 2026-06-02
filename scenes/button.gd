extends Button

func _on_pressed() -> void:
	gameover()

func gameover():
	get_tree().change_scene_to_file("res://scenes/playground.tscn")
	GameManager.score = 0
	

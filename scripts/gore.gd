extends Node
const BLOOD_FLOOR = preload("uid://dlj3ouql8k5tn")

func _ready() -> void:
	add_to_group("gore_manager")

func death(spot: Vector2, size: float = 1):
	var blood_floor = BLOOD_FLOOR.instantiate()
	blood_floor.global_position = spot
	blood_floor.scale *= Vector2(size, size)
	get_tree().root.add_child(blood_floor)
	

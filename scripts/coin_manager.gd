extends Node
const COIN = preload("uid://5nf6x2feiyx3")

func _ready() -> void:
	add_to_group("coin_manager")

func spawn_coin(spot: Vector2, value: int, is_big: bool):
	var coin = COIN.instantiate()
	coin.global_position = spot
	coin.value = value
	coin.is_big = is_big
	add_child(coin)

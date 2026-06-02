extends Area2D

var value: int = 5
var is_big: bool = false
@onready var mesh: MeshInstance2D = $MeshInstance2D

func _ready() -> void:
	print(is_big)
	if is_big:
		modulate = Color.YELLOW

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.update_score_by(value)
		queue_free()

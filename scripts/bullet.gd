extends Area2D

@export var _speed = 3000.0
@export var _damage = 50.0
@export var _offset_angle: float = 10.0
var offset: float

func get_damage():
	return _damage

func _ready() -> void:
	offset = randf_range(deg_to_rad(_offset_angle), -deg_to_rad(_offset_angle))
	add_to_group("bullets")

func _physics_process(delta: float) -> void:
	position += transform.x.rotated(offset) * _speed * delta

func _on_timer_timeout() -> void:
	queue_free()

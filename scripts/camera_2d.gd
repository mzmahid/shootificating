extends Camera2D

@export var max_shake: float = 5.0
@export var shake_fade: float = 25.0

var _shake_strenght: float = 0.0

func _ready() -> void:
	GameManager.camera = self

func trigger_shake() -> void:
	_shake_strenght = max_shake
	
func _process(delta: float) -> void:
	if _shake_strenght > 0.01:
		print(_shake_strenght)
		_shake_strenght = lerp(_shake_strenght, 0.0, shake_fade * delta)
		offset = Vector2(randf_range(-max_shake, max_shake), randf_range(-max_shake, max_shake))

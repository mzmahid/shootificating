extends Area2D

var player: CharacterBody2D
@onready var anim_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var gore_manager: Node

var _move_direction: Vector2 = Vector2.ZERO
@export var _health: float = 500.0
@export var _speed: float = 50.0
var dying: bool = false

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	gore_manager = get_tree().get_first_node_in_group("gore_manager")

func _physics_process(delta: float) -> void:
	if not is_instance_valid(player):
		queue_free()
		return
	_move_direction = global_position.direction_to(player.global_position)
	if dying:
		pass
	elif position.distance_to(player.position) <= 20:
		print("get hit by big boi")
		player.damage()
	else:
		anim_sprite.play("walk")
		position += _move_direction * delta * _speed
	
	if(_health <= 0):
		dying = true
		anim_sprite.play("death")
		set_process(false)
		await anim_sprite.animation_finished
		gore_manager.death(global_position, 2.5)
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	print("big boooi")
	if area.is_in_group("bullets"):
		_health -= area._damage
		area.queue_free()
		#is_staggered = true

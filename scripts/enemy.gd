extends Area2D

var player: CharacterBody2D
var gore_manager: Node
@onready var anim_sprite: AnimatedSprite2D = $AnimatedSprite2D

@export var stagger_time = 0.5

var _move_direction: Vector2 = Vector2.ZERO
@export var _health: float = 100.0
@export var _speed: float = 200.0
var is_staggered = false
var dying = false
var stagger_counter = stagger_time

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	gore_manager = get_tree().get_first_node_in_group("gore_manager")

func _physics_process(delta: float) -> void:
	_move_direction = global_position.direction_to(player.global_position)

	#attack player
	if dying:
		pass
	elif is_staggered:
		anim_sprite.play("fall")
		stagger_counter = max(stagger_counter - delta, 0.0)
		if stagger_counter <= 0:
			stagger_counter = stagger_time
			is_staggered = false
	elif position.distance_to(player.position) <= 20:
		anim_sprite.play("attack")
		player.damage()
	else:
		anim_sprite.play("walk")
		position += _move_direction * delta * _speed

	#die bitch
	if(_health <= 0):
		dying = true
		anim_sprite.play("death")
		set_process(false)
		await anim_sprite.animation_finished
		gore_manager.death(global_position)
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("bullets"):
		_health -= area._damage
		area.queue_free()
		is_staggered = true

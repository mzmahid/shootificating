extends Area2D

var player: CharacterBody2D
var gore_manager: Node
@onready var anim_sprite: AnimatedSprite2D = $AnimatedSprite2D

@export var stagger_time = 0.5
@export var hit_timer: float = 0.3

var _move_direction: Vector2 = Vector2.ZERO
@export var _health: float = 1000.0
@export var _speed: float = 5.0
var _difficulty: int = 5
var is_staggered = false
var dying = false
var stagger_counter = stagger_time

func _set_difficulty(num: int):
	_difficulty = num

func _ready() -> void:
	_speed += _difficulty * 30
	_health += _difficulty * 20
	player = get_tree().get_first_node_in_group("player")
	gore_manager = get_tree().get_first_node_in_group("gore_manager")

func _physics_process(delta: float) -> void:
	_move_direction = global_position.direction_to(player.global_position)

	#attack player
	if dying:
		pass
	elif position.distance_to(player.position) <= 20:
		hit_timer = max(hit_timer - delta, 0.0)
		if hit_timer <= 0:
			player.damage()
			hit_timer = 0.3
	else:
		anim_sprite.play("walk")
		position += _move_direction * delta * _speed

	#die bitch
	if(_health <= 0):
		dying = true
		#anim_sprite.play("death")
		set_process(false)
		await anim_sprite.animation_finished
		#await get_tree().create_timer(0.5).timeout
		gore_manager.death(global_position)
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	print("big boooi")
	if area.is_in_group("bullets"):
		_health -= area._damage
		area.queue_free()
		is_staggered = true

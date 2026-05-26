extends Area2D

var player: CharacterBody2D
var gore_manager: Node
@onready var anim_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var damage_flash_timer: Timer = $damage_flash_timer
@export var stagger_time = 0.5

var shader_material: ShaderMaterial

var _move_direction: Vector2 = Vector2.ZERO
@export var _health: float = 100.0
@export var _speed: float = 200.0
var dying = false

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	gore_manager = get_tree().get_first_node_in_group("gore_manager")
	shader_material = ShaderMaterial.new()
	shader_material.shader = preload("uid://cwodj34oiqef0")
	#anim_sprite.material = null

func _physics_process(delta: float) -> void:
	if not is_instance_valid(player):
		queue_free()
		return
	_move_direction = global_position.direction_to(player.global_position)

	#attack player
	if dying:
		pass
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
		anim_sprite.material = shader_material
		damage_flash_timer.start()

func _on_damage_flash_timer_timeout() -> void:
	anim_sprite.material = null

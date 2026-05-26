extends CharacterBody2D

const BULLET = preload("uid://bgrjitwk0s804")
const GAME_OVER = preload("uid://cb8fwhvn2l5qq")
@export var _speed = 500.0
@export var _accelaration = 8.0
@onready var sprite: AnimatedSprite2D = $live_flesh
@onready var weapon_body: Sprite2D = $hand/weapon_body
@onready var invincible_timer: Timer = $invincible_timer

var shader_material: ShaderMaterial

@export var health: int = 3

var move_direction = Vector2.ZERO
var should_flip: bool = false
var is_invincible = false

func _ready() -> void:
	shader_material = ShaderMaterial.new()
	shader_material.shader = preload("uid://cvtntn25ifx8j")
	sprite.material = null
	add_to_group("player")
	pass
	
func damage():
	if is_invincible:
		sprite.material = shader_material
		return
	health -= 1
	is_invincible = true
	invincible_timer.start()

func _physics_process(delta: float) -> void:
		
	if health <= 0:
		set_physics_process(false) 
		GameManager._game_over()
		return
	
	if Input.is_action_just_pressed("cancle"):
		get_tree().quit()
	move_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var target_velocity = move_direction * _speed
	velocity = velocity.move_toward(target_velocity, _accelaration * _speed * delta)
	
#flip sprite using mouse direction relavetive to player
	var mouse_pos = get_global_mouse_position()
	if mouse_pos.x < global_position.x:
		sprite.flip_h = true
		weapon_body.flip_v = true
	elif mouse_pos.x > global_position.x:
		sprite.flip_h = false
		weapon_body.flip_v = false

	if velocity.length() > 0.1:
		sprite.play("walk")
	else:
		sprite.play("idle")

	move_and_slide()

func _on_invincible_timer_timeout() -> void:
	sprite.material = null
	is_invincible = false

extends Marker2D

const BULLET = preload("uid://bgrjitwk0s804")

@onready var muzzle: Marker2D = $weapon_body/muzzle
@onready var muzzle_flash: Sprite2D = $weapon_body/muzzle/muzzle_flash
@onready var shot_sound: AudioStreamPlayer2D = $shot_sound

@export var flash_timer: float = 0.1
@export var cooldown_timer: float = 0.5
var flash_timer_count: float = flash_timer
var cooldown_count: float = cooldown_timer

func _process(delta: float) -> void:
	#rotate the gun uisng mouse position
	look_at(get_global_mouse_position())

	#fire bullet and cooldown management
	cooldown_count = max(cooldown_count - delta, 0.0)
	flash_timer_count = max(flash_timer_count - delta, 0.0)
	if flash_timer_count <= 0:
		muzzle_flash.hide()
	if Input.is_action_pressed("shoot"):
		if not shot_sound.playing:
			shot_sound.play()
		if cooldown_count <= 0:
			cooldown_count = cooldown_timer
			flash_timer_count = flash_timer
			muzzle_flash.show()
			var bullet = BULLET.instantiate()
			bullet.global_position = muzzle.global_position
			bullet.global_rotation = muzzle.global_rotation
			get_tree().root.add_child(bullet)
			GameManager.camera.trigger_shake()
	else:
		shot_sound.stop()

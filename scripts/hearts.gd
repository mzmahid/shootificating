#for anyone reading this, I am sorry if you die of cring, this is officially my worst code ever.
#I am sorry you had to see this
#BUT IT WORKS!!

extends Node2D

@onready var heart: Sprite2D = $Heart
@onready var heart_2: Sprite2D = $Heart2
@onready var heart_3: Sprite2D = $Heart3
@onready var player: CharacterBody2D = $".."

func _process(delta: float) -> void:
	if player.health == 0:
		heart.visible = false
		heart_2.visible = false
		heart_3.visible = false
	elif player.health == 1:
		heart_2.visible = false
		heart_3.visible = false
	elif player.health == 2:
		heart_3.visible = false

extends RichTextLabel

func _ready() -> void:
		text += str(GameManager.score)

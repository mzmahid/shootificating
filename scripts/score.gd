extends RichTextLabel

@export var text_content: String = "Score: "

func _process(delta: float) -> void:
	text = text_content + str(GameManager.score)

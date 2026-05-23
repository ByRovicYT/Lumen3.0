extends Area2D

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.time_frozen = true
		if body.has_method("show_message"):
			body.show_message("Zona segura: tiempo pausado")

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.time_frozen = false

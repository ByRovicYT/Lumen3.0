extends Area2D

@export var door_path: NodePath
var is_pressed: bool = false

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if not is_pressed and body.is_in_group("player"):
		is_pressed = true
		if has_node("Sprite2D"):
			get_node("Sprite2D").modulate = Color(0.3, 1.0, 0.3) # Turn green
		if body.has_method("show_message"):
			body.show_message("¡Interruptor activado!")
		
		if not door_path.is_empty():
			var door = get_node_or_null(door_path)
			if door and door.has_method("open"):
				door.open()

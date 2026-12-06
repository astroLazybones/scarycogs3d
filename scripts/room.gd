extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		print(event.relative.x)
		$Player.rotation.y = $Player.rotation.y + event.relative.x/-1000
		$Player.rotation.x = max(min($Player.rotation.x + event.relative.y/-1000, deg_to_rad(85)), deg_to_rad(-85))
	if event.is_action_pressed("Quit"):
		get_tree().quit()

extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		Input.set_mouse_mode(Input.MOUSE_MODE_CONFINED)
	else:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion && !Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		print(event.relative.x)
		self.rotation.y = self.rotation.y + event.relative.x/-1000
		self.rotation.x = max(min(self.rotation.x + event.relative.y/-1000, deg_to_rad(85)), deg_to_rad(-85))

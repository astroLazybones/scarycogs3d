extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $Fadein.modulate[3] > 0:
		$Fadein.modulate[3] = $Fadein.modulate[3] - (delta/8)
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		Input.set_mouse_mode(Input.MOUSE_MODE_CONFINED)
	else:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _unhandled_input(event: InputEvent) -> void:
	if !Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		if event is InputEventMouseMotion:
			self.rotation.y = self.rotation.y + event.relative.x/-500
			self.rotation.x = max(min(self.rotation.x + event.relative.y/-500, deg_to_rad(85)), deg_to_rad(-85))
		elif event.is_action_pressed("Clicky"):
			Input.set_mouse_mode(Input.MOUSE_MODE_CONFINED)
	if event.is_action_pressed("Zoomin"):
		self.fov = max(self.fov -10, 50)
	elif event.is_action_pressed("Zoomout"):
		self.fov = min(self.fov +10, 90)

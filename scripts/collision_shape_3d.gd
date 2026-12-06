extends StaticBody3D

var regular = preload("res://assets/used/images/crosshair.png")
var hover = preload("res://assets/used/images/crosshair45.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		Input.set_custom_mouse_cursor(hover)
	else:
		Input.set_custom_mouse_cursor(regular)

func _mouse_enter():
	Input.set_custom_mouse_cursor(hover)

func _mouse_exit():
	if !Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		Input.set_custom_mouse_cursor(regular)

func _input_event(camera: Camera3D, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int):
	pass

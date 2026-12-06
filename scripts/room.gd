extends Node3D

var regular = preload("res://assets/used/images/crosshair.png")
var clicking = preload("res://assets/used/images/crosshair45.png")
var hover = preload("res://assets/used/images/crosshairhov.png")
var shapeee = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		Input.set_custom_mouse_cursor(clicking, 0,Vector2(19,19))
	elif shapeee == 1:
		Input.set_custom_mouse_cursor(hover, 0,Vector2(19,19))
	else:
		Input.set_custom_mouse_cursor(regular, 0,Vector2(19,19))


func _on_static_body_3d_mouse_entered() -> void:
	shapeee = 1
	if !Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		Input.set_custom_mouse_cursor(hover, 0,Vector2(19,19))


func _on_static_body_3d_mouse_exited() -> void:
	shapeee = 2
	if !Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		Input.set_custom_mouse_cursor(regular, 0,Vector2(19,19))


func _on_static_body_3d_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event.is_action_pressed("Clicky"):
		$Cog/Tick.play()

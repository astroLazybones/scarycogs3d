extends Node3D

var regular = preload("res://assets/used/images/crosshair.png")
var clicking = preload("res://assets/used/images/crosshair45.png")
var hover = preload("res://assets/used/images/crosshairhov.png")
var fogchance = -1000
var shapeee = 0
var countdown = 30
var cogg = false
var vb = false
var locked = true
var chest = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		Input.set_custom_mouse_cursor(clicking, 0, Vector2(19,19))
	elif shapeee == 1 || $CodeHandler/SpareCursorHandle.position.x == 1:
		Input.set_custom_mouse_cursor(hover, 0, Vector2(19,19))
	else:
		Input.set_custom_mouse_cursor(regular, 0, Vector2(19,19))

# tha cog	

func _cog_mouse_entered() -> void:
	shapeee = 1
	if !Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		Input.set_custom_mouse_cursor(hover, 0,Vector2(19,19))

func _cog_mouse_exited() -> void:
	shapeee = 2
	cogg = false
	if !Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		Input.set_custom_mouse_cursor(regular, 0,Vector2(19,19))


func _cog_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event.is_action_pressed("Clicky") && Input.is_action_just_pressed("Clicky") && Input.is_action_pressed("LockVision"):
		cogg = true
		$Cog/Tick.play()

# vent / fog

func _on_vent_button_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event.is_action_pressed("Clicky") && Input.is_action_just_pressed("Clicky") && Input.is_action_pressed("LockVision"):
		$Cog/Tick.play()
		$SouthWall/Fan/FanSound.playing = !$SouthWall/Fan/FanSound.playing

func _on_vent_button_mouse_entered() -> void:
	vb = true
	shapeee = 1

func _on_vent_button_mouse_exited() -> void:
	vb = false
	shapeee = 2

# door

func _on_static_body_3d_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event.is_action_pressed("Clicky") && Input.is_action_pressed("LockVision") && Input.is_action_just_pressed("Clicky"):
		if locked:
			$WestWall/Door/StaticBody3D/TechnicallyHandleRattle.play()
		elif $WestWall/Door.rotation.y == 0:
			$WestWall/Door/StaticBody3D/DoorOpen.play()
			$Exit.visible = true
			$WestWall/Door.rotation_degrees.y = -38
			$WestWall/Door.position.x = -2.61
			$WestWall/Door.position.y = -1.47
			$WestWall/Door.position.z = 1.46

func _on_static_body_3d_mouse_entered() -> void:
	if !locked && $WestWall/Door.rotation.y != 0:
		shapeee = 2

func _on_static_body_3d_mouse_exited() -> void:
	shapeee = 1

# lights

func _on_switch_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event.is_action_pressed("Clicky") && Input.is_action_pressed("LockVision") && Input.is_action_just_pressed("Clicky"):
		$Switch/Tick.play()
		$Switch/SwitchArt.flip_v = !$Switch/SwitchArt.flip_v

func _on_switch_mouse_entered() -> void:
	shapeee = 1
	
func _on_switch_mouse_exited() -> void:
	shapeee = 2
	
# crank cursor shape stuff

func _on_left_turner_mouse_entered() -> void:
	shapeee = 1

func _on_left_turner_mouse_exited() -> void:
	shapeee = 2

func _on_right_turner_mouse_entered() -> void:
	shapeee = 1

func _on_right_turner_mouse_exited() -> void:
	shapeee = 2

# hidden button

func _on_hidden_button_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event.is_action_pressed("Clicky") && Input.is_action_pressed("LockVision") && Input.is_action_just_pressed("Clicky") && $HiddenButton.visible && locked:
		$Key.visible = true
		$HiddenButton/Tick.play()
		$LockCheck.position = Vector3(1,0,0)

func _on_hidden_button_mouse_entered() -> void:
	shapeee = 1 * (-int($HiddenButton.visible)+2)

func _on_hidden_button_mouse_exited() -> void:
	shapeee = 2
	
# exit

func _on_exit_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if Input.is_action_just_pressed("Clicky") && Input.is_action_pressed("LockVision") && event.is_action_pressed("Clicky"):
		if countdown > 0:
			var file = FileAccess.open("user://ty4play.ingfast", FileAccess.WRITE)
			file.store_string(">>>")
		get_tree().change_scene_to_file("res://scenes/ExitingHouse.tscn")

func _on_exit_mouse_entered() -> void:
	shapeee = 1


func _on_exit_mouse_exited() -> void:
	shapeee = 2

# key

func _on_key_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if Input.is_action_just_pressed("Clicky") && Input.is_action_pressed("LockVision") && event.is_action_pressed("Clicky"):
		$Key/Tick.play()
		locked = false
		$Key.visible = false

func _on_key_mouse_entered() -> void:
	shapeee = 1

func _on_key_mouse_exited() -> void:
	shapeee = 2

# now all at once (sounded like a cool comment) (probably a bad idea to do this in 1 node though idk)

func _physics_process(delta: float) -> void:
	countdown = max(countdown - delta, 0.0)
	if Input.is_action_just_pressed("Clicky") && Input.is_action_pressed("LockVision") && vb:
		$VentButton.position.z = 5.4
	elif !Input.is_action_pressed("Clicky") || !vb:
		$VentButton.position.z = 5
	if Input.is_action_pressed("Clicky") && Input.is_action_pressed("LockVision") && cogg:
		$Cog.rotation_degrees.z = max($Cog.rotation_degrees.z + -2, -180.0)
	if $SouthWall/Fan/FanSound.playing:
		$SouthWall/Fan.rotate_z(-0.2)
		$ZaWarudo.environment.fog_light_energy = max($ZaWarudo.environment.fog_light_energy - 0.002, 0.0)
		$Fog.playing = false
		fogchance = max(fogchance - 4, -1000.0)
		if countdown == 0.0:
			$Cog.rotate_z(0.005)
	else:
		if $Fog.playing:
			$ZaWarudo.environment.fog_light_energy = min($ZaWarudo.environment.fog_light_energy + 0.001, 0.80)
			fogchance = -300
			if $ZaWarudo.environment.fog_light_energy >= 0.795:
				get_tree().change_scene_to_file("res://scenes/Death.tscn")
		elif randi_range(1+fogchance,10000) >= 10000 && fogchance > 0 && countdown == 0.0:
			$Fog.playing = true
		else:
			fogchance += 3

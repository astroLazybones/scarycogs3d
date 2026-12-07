extends Node3D

var regular = preload("res://assets/used/images/crosshair.png")
var clicking = preload("res://assets/used/images/crosshair45.png")
var hover = preload("res://assets/used/images/crosshairhov.png")
var shapeee = 0
var cogg = false
var buttonsink = false
var fogchance = 0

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
	shapeee = 1
	if !Input.is_action_pressed("Clicky"):
		buttonsink = true

func _on_vent_button_mouse_exited() -> void:
	shapeee = 2
	buttonsink = false


# now all at once (sounded like a cool comment) (probably a bad idea to do this in 1 node though idk)

func _physics_process(delta: float) -> void:
	if buttonsink && Input.is_action_pressed("Clicky") && Input.is_action_pressed("LockVision"):
		$VentButton.position.z = 5.4
	else:
		$VentButton.position.z = 5
	if Input.is_action_pressed("Clicky") && Input.is_action_pressed("LockVision") && cogg == true:
		$Cog.rotation_degrees.z = max($Cog.rotation_degrees.z + -1.8, -180.0)
	if $SouthWall/Fan/FanSound.playing:
		$SouthWall/Fan.rotate_z(-0.2)
		$ZaWarudo.environment.fog_light_energy = max($ZaWarudo.environment.fog_light_energy - 0.0005, 0.0)
		$Fog.playing = false
		fogchance = max(fogchance - 2, -600.0)
	else:
		if $Fog.playing:
			$ZaWarudo.environment.fog_light_energy = min($ZaWarudo.environment.fog_light_energy + 0.001, 0.75)
			print($ZaWarudo.environment.fog_light_energy)
			fogchance = 0
		elif randi_range(1+fogchance,2000) == 5000 && fogchance >= 0:
			$Fog.playing = true
		else:
			fogchance += 3


func _on_uno_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	pass # Replace with function body.


func _on_dos_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	pass # Replace with function body.


func _on_tres_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	pass # Replace with function body.


func _on_quatro_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	pass # Replace with function body.

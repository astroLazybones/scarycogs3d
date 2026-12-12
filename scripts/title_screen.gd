extends Node3D

var threesixty = 0
var fadeout = false
var playbut = false
var setbut = false
var quit = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.set_custom_mouse_cursor(null)
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	
	if FileAccess.file_exists("user://mute.pls"):
		var mutfile = FileAccess.open("user://mute.pls", FileAccess.READ)
		if mutfile.get_as_text() == "shh":
			$ThemeSong.playing = false
	
	if FileAccess.file_exists("user://thankyou.4playing"):
		var file = FileAccess.open("user://thankyou.4playing", FileAccess.READ)
		if file.get_as_text() == "<3":
			$Camera3D/Comp.visible = true
	
	if FileAccess.file_exists("user://ty4play.ingfast"):
		var fastfile = FileAccess.open("user://ty4play.ingfast", FileAccess.READ)
		if fastfile.get_as_text() == ">>>":
			$Camera3D/SpeedComp.visible = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Camera3D/Title.rotation.z = cos(deg_to_rad(threesixty*90))/5
	threesixty = (threesixty + delta)
	if fadeout:
		$Camera3D/Fade.modulate = $Camera3D/Fade.modulate + Color(0,0,0,delta) 
	if $Camera3D/Fade.modulate[3] >= 1:
		if quit:
			get_tree().quit()
		else:
			get_tree().change_scene_to_file("res://scenes/Room.tscn")

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Clicky"):
		if playbut && !fadeout:
			fadeout = true
			$Tick.play()
		if setbut && !fadeout:
			get_tree().change_scene_to_file("res://scenes/Settings.tscn")

# i did this as a work around to a problem that occured during using a the input signal for the buttons
# buuuuuut it didnt fix it and once i actually fixed it i didnt bother putting this back
# and i still probably wont unless something happens

func _on_play_mouse_entered() -> void:
	if !fadeout:
		playbut = true

func _on_play_mouse_exited() -> void:
	if !fadeout:
		playbut = false

func _on_settings_mouse_entered() -> void:
	if !fadeout:
		setbut = true

func _on_settings_mouse_exited() -> void:
	if !fadeout:
		setbut = false

func _on_quit_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event.is_action_pressed("Clicky") && Input.is_action_just_pressed("Clicky") && !fadeout:
		quit = true
		fadeout = true

func _on_switch_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event.is_action_pressed("Clicky") && Input.is_action_just_pressed("Clicky"):
		$Switch/Tick.play()
		$%SwitchArt.flip_v = !$%SwitchArt.flip_v

func _on_comp_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event.is_action_pressed("Clicky") && Input.is_action_just_pressed("Clicky"):
		$Camera3D/Comp/Ping.play()


func _on_speed_comp_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event.is_action_pressed("Clicky") && Input.is_action_just_pressed("Clicky"):
		$Camera3D/SpeedComp/Ping.play()

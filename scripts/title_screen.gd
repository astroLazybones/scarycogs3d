extends Node3D

var threesixty = 0
var fadeout = false
var playbut = false
var setbut = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.set_custom_mouse_cursor(null)
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Title.rotation.z = cos(deg_to_rad(threesixty*90))/5 - 0.13
	threesixty = (threesixty + delta)
	if fadeout:
		$Fade.modulate = $Fade.modulate + Color(0,0,0,delta) 
	if $Fade.modulate[3] >= 1:
		if playbut:
			get_tree().change_scene_to_file("res://scenes/Room.tscn")
		else:
			get_tree().change_scene_to_file("res://scenes/Settings.tscn")

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Clicky"):
		if playbut && !fadeout:
			fadeout = true
			$Tick.play()
		if setbut && !fadeout:
			$Tick.play()
			fadeout = true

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

extends Node2D

var fadeout = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.set_custom_mouse_cursor(null)
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if fadeout == true:
		$Fade.color = $Fade.color + Color(0,0,0,delta) 
	if $Fade.color[3] >= 1:
		get_tree().change_scene_to_file("res://scenes/TitleScreen.tscn")
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Clicky"):
		fadeout = true

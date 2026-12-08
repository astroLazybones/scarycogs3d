extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Fullscreen/BoxBox/Tick.visible = DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN

func _on_fullscreen_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action("Clicky") && Input.is_action_just_pressed("Clicky"):
		if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)


func _on_exit_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action("Clicky") && Input.is_action_just_pressed("Clicky"):
		get_tree().change_scene_to_file("res://scenes/TitleScreen.tscn")

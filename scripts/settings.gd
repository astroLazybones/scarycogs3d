extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if FileAccess.file_exists("user://mute.pls"):
		var mutfile = FileAccess.open("user://mute.pls", FileAccess.READ)
		if mutfile.get_as_text() != "shh":
			$Mute/BoxBox/Tick.visible = false
	else:
		$Mute/BoxBox/Tick.visible = false
	$Tick.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Fullscreen/BoxBox/Tick.visible = DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN

func _on_fullscreen_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action("Clicky") && Input.is_action_just_pressed("Clicky"):
		$Tick.play()
		if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)


func _on_exit_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action("Clicky") && Input.is_action_just_pressed("Clicky"):
		get_tree().change_scene_to_file("res://scenes/TitleScreen.tscn")


func _on_mute_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action("Clicky") && Input.is_action_just_pressed("Clicky"):
		if $Mute/BoxBox/Tick.visible:
			FileAccess.open("user://mute.pls", FileAccess.WRITE).store_string("ahhh")
		else:
			FileAccess.open("user://mute.pls", FileAccess.WRITE).store_string("shh")
		$Mute/BoxBox/Tick.visible = !$Mute/BoxBox/Tick.visible

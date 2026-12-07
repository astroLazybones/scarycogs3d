extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.set_custom_mouse_cursor(null)
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$ouch.volume_linear = $ouch.volume_linear - delta/8.0
	$line.modulate[3] -= delta/8.0
	if $line.modulate[3] <= 0:
		get_tree().change_scene_to_file("res://scenes/TitleScreen.tscn")

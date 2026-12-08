extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Fullscreen/ColorRect/Sprite2D.visible = DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN

func _on_exit_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	print("pop")

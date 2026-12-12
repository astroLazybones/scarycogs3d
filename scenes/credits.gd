extends Node3D

var timer = 0
var step = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var file = FileAccess.open("user://thankyou.4playing", FileAccess.WRITE)
	file.store_string("<3")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer += delta
	if step == 0:
		if timer >= 4:
			timer = 0
			step += 1
			$Credits.text = "Did you really think that was\nALL there was to this game?"
	elif step == 1:
		if timer >= 5:
			timer = 0
			step += 1
			$Credits.text = "If so, you would actually be right.\nThat is all there was to it."
	elif step == 2:
		if timer >= 5:
			timer = 0
			step += 1
			$Credits.text = "I hope you somehow enjoyed\nplaying this game."
	elif step == 3:
		if timer >= 5:
			timer = 0
			step += 1
			$Credits.text = "Bye bye!"
	elif step == 4:
		if timer >= 4.5:
			get_tree().change_scene_to_file("res://scenes/TitleScreen.tscn")

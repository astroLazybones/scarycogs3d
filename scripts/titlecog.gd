extends StaticBody3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !$%SwitchArt.flip_v:
		self.rotate_z(delta)
	else:
		self.rotate_z(delta/2)

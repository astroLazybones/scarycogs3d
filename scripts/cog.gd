extends StaticBody3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	self.rotation.z = min(self.rotation.z + 0.006, deg_to_rad(180))
	if self.rotation.z >= deg_to_rad(179):
		get_tree().change_scene_to_file("res://scenes/Death.tscn")

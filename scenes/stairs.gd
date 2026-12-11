extends Node3D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if self.position.y > -12:
		self.position.z = max(self.position.z - delta, -12.0)
		self.position.y = max(self.position.z - delta, -12.0)
	else:
		$"../Camera3D".rotation.x = lerp($"../Camera3D".rotation.x, 0.0, 0.2)
		$"../Camera3D/lv".modulate[3] = lerp($"../Camera3D/lv".modulate[3], 1.0, 0.3*delta)
		$"../Camera3D/re".modulate[3] = lerp($"../Camera3D/re".modulate[3], 1.0, 0.3*delta)

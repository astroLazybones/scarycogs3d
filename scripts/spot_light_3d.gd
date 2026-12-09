extends SpotLight3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.visible = $"../../Switch/SwitchArt".flip_v
	$"../../Lighting".visible = !$"../../Switch/SwitchArt".flip_v
	$"../../ZaWarudo".environment.fog_density = 0.03 + -int($"../../Switch/SwitchArt".flip_v)

func _physics_process(delta: float) -> void:
	if $"../../Switch/SwitchArt".flip_v:
		$"../../Cog".rotation_degrees.z = max($"../../Cog".rotation_degrees.z - rad_to_deg(0.0025), -180)

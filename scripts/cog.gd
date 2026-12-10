extends StaticBody3D

var countdown = 30
var soundedalarm = false 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	countdown = max(countdown - delta, 0.0)
	if countdown <= 0:
		if !soundedalarm:
			$%Failure.play()
			soundedalarm = true
		self.rotation.z = min(self.rotation.z + 0.006, deg_to_rad(180))
		$FlowSound.volume_db = -30.0 + ((self.rotation_degrees.z+180.0)/360.0)*(30.0-11.0)
		if self.rotation.z >= deg_to_rad(179):
			get_tree().change_scene_to_file("res://scenes/Death.tscn")
	$%ValveInteg.text = """Valve
Self
Hold
Integrity:
""" + str(max(round(countdown * 10)/10, 0.0))

func _process(delta:float):
	if self.rotation.z >= deg_to_rad(0):
		$CogArt.modulate[1] = -(self.rotation_degrees.z-180)/180
		$CogArt.modulate[2] = -(self.rotation_degrees.z-180)/180
	else:
		$CogArt.modulate[1] = 1
		$CogArt.modulate[2] = 1

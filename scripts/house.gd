extends Sprite3D

var timer = 0
var sun = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.set_custom_mouse_cursor(null)
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$"../Camera3D/Fadein".color[3] -= delta/5

func _physics_process(delta: float) -> void:
	if self.position.y > -8.65 && sun && Input.is_action_pressed("Clicky"):
		$"../Sun".rotation.z = max($"../Sun".rotation.z - 0.015, deg_to_rad(-750))
		$Crumbling.playing = true
		$"../Rublee".emitting = true
		$"../Rublee2".emitting = true
		$"../Rublee3".emitting = true
		self.position.x = sin(timer)
		self.position.y = 50-(timer/25.0)
		timer += delta*100.0
	elif $"../Sun".rotation_degrees.z <= -750:
		self.visible = false
		$Crumbling.playing = false
		$"../Rublee".emitting = false
		$"../Rublee2".emitting = false
		$"../Rublee3".emitting = false
		if $"../Camera3D/SnapOut".position.y < 0:
			$"../Camera3D/SnapOut".position.y = min($"../Camera3D/SnapOut".position.y + delta*100, 0.0)
		else:
			get_tree().change_scene_to_file("res://scenes/TitleScreen.tscn")
	else:
		$Crumbling.playing = false
		$"../Rublee".emitting = false
		$"../Rublee2".emitting = false
		$"../Rublee3".emitting = false
		

func _on_sun_mouse_entered() -> void:
	sun = true

func _on_sun_mouse_exited() -> void:
	sun = false

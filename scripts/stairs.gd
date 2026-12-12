extends Node3D

var lef = true
var leaving = false

func _ready():
	Input.set_custom_mouse_cursor(null)
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if self.position.y > -12:
		self.position.z = max(self.position.z - delta, -12.0)
		self.position.y = max(self.position.z - delta, -12.0)
	elif !leaving:
		$"../Camera3D/lv".visible = true
		$"../Camera3D/re".visible = true
		$"../Camera3D".rotation.x = lerp($"../Camera3D".rotation.x, 0.0, 0.2)
		$"../Camera3D/lv".modulate[3] = lerp($"../Camera3D/lv".modulate[3], 1.0, 0.5*delta)
		$"../Camera3D/re".modulate[3] = lerp($"../Camera3D/re".modulate[3], 1.0, 0.5*delta)
	else:
		$"../Camera3D/re".position = Vector2i(98,50)
		self.position.z = max(self.position.z - delta, -14.0)
		self.position.y = max(self.position.z - delta, -14.0)
		$"../Camera3D/re".modulate[3] = lerp($"../Camera3D/re".modulate[3], 0.0, 2*delta)
		$"../Camera3D/FadeOut".rotate_z(delta*1.2)
		$"../Camera3D/FadeOut".mesh.size = Vector3($"../Camera3D/FadeOut".mesh.size[0]+delta/1.3,$"../Camera3D/FadeOut".mesh.size[1]+delta/1.3,0)
		if $"../Camera3D/FadeOut".mesh.size.x >= 2:
			$"../Camera3D/lv".modulate[3] = lerp($"../Camera3D/lv".modulate[3], 0.0, 3*delta)
		if $"../Camera3D/FadeOut".mesh.size.x >= 8:
			get_tree().change_scene_to_file("res://scenes/Outside.tscn")
		
		
func _on_lv_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("Clicky") && Input.is_action_just_pressed("Clicky") && !leaving: # by now you would have thought i would change this because its unlikely that you can have THAT bug happen here but im scared of it happening again so im STILL not making this normal
		leaving = true


func _on_re_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("Clicky") && Input.is_action_just_pressed("Clicky") && !leaving:
		$"../Camera3D/re".position = Vector2i(randi_range(0,640), randi_range(0,480))

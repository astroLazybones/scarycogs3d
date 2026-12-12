extends Sprite3D

var crankedto = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Nob.rotation_degrees.x = 90

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_nob_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if Input.is_action_just_pressed("Clicky") && event.is_action_pressed("Clicky") && Input.is_action_pressed("LockVision"):
		$Nob/Tick.play()
		crankedto += 1
		$Nob.rotation_degrees.x = $Nob.rotation_degrees.x + 360/20.0
		if crankedto == 11:
			$Nob/Correct.play()
			$"../CodeHandler".visible = true
			$"../Submit".visible = true
			$"../Clear".visible = true
		elif crankedto > 11:
			$Nob/Wrong.play()
			crankedto = 0
			$Nob.rotation_degrees.x = 90
			$"../CodeHandler".visible = false
			$"../Submit".visible = false
			$"../Clear".visible = false

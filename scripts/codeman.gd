extends Node3D

# tf do i do about the cursor

var curdig = 0
var digs = []
var cl = []
var solution = []
var fin = false
var first = true
var times = 1
var options = [1,2,3,4]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !fin:
		if len(digs) > 0:
			$Dig1.text = str(digs[0])
		else:
			$Dig1.text = "_"
		if len(digs) > 1:
			$Dig2.text = str(digs[1])
		else:
			$Dig2.text = "_"
		if len(digs) > 2:
			$Dig3.text = str(digs[2])
		else:
			$Dig3.text = "_"
		if len(digs) > 3:
			$Dig4.text = str(digs[3])
		else:
			$Dig4.text = "_"


func _on_uno_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if Input.is_action_just_pressed("Clicky") and event.is_action_pressed("Clicky") and Input.is_action_pressed("LockVision"):
		if len(digs) <= 3 && !fin:
			$Keypad/Tick.play()
			digs.append(1)


func _on_dos_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if Input.is_action_just_pressed("Clicky") and event.is_action_pressed("Clicky") and Input.is_action_pressed("LockVision"):
		if len(digs) <= 3 && !fin:
			$Keypad/Tick.play()
			digs.append(2)


func _on_tres_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if Input.is_action_just_pressed("Clicky") and event.is_action_pressed("Clicky") and Input.is_action_pressed("LockVision"):
		if len(digs) <= 3 && !fin:
			$Keypad/Tick.play()
			digs.append(3)

func _on_quatro_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if Input.is_action_just_pressed("Clicky") and event.is_action_pressed("Clicky") and Input.is_action_pressed("LockVision"):
		if len(digs) <= 3 && !fin:
			$Keypad/Tick.play()
			digs.append(4)


func _on_clear_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if Input.is_action_just_pressed("Clicky") and event.is_action_pressed("Clicky") and Input.is_action_pressed("LockVision"):
		if !fin:
			$Keypad/Tick.play()
			digs = []
			$Dig1.modulate = Color("#ffffff")
			$Dig2.modulate = Color("#ffffff")
			$Dig3.modulate = Color("#ffffff")
			$Dig4.modulate = Color("#ffffff")


func _on_submit_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if Input.is_action_just_pressed("Clicky") and event.is_action_pressed("Clicky") and Input.is_action_pressed("LockVision"):
		if !fin:
			$Keypad/Tick.play()
			if len(digs) > 3:
				if first:
					for i in range(4):
						if (randi_range(times,4) == 4 && first):
							solution.append(digs[i])
							first = false
						else:
							options = [1,2,3,4]
							options.erase(digs[i])
							solution.append(options.pick_random())
						times += 1
				for i in len(digs):
					if digs[i] == solution[i]:
						cl.append(Color("00b400ff"))
					else:
						cl.append(Color("b20000ff"))
				$Dig1.modulate = cl[0]
				$Dig2.modulate = cl[1]
				$Dig3.modulate = cl[2]
				$Dig4.modulate = cl[3]
				if cl == [Color("00b400ff"),Color("00b400ff"),Color("00b400ff"),Color("00b400ff")]:
					fin = true
					$"../Arrows".visible = true
					$SpareCursorHandle.position.x = 2
					$Keypad/Correct.play()
				else:
					$Keypad/Wrong.play()
				cl = []
			else:
				$Keypad/Wrong.play()

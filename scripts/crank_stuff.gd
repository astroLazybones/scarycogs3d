extends Node3D

var holewall = preload("res://assets/used/images/ventwallwithhole.png")
var initial = false
var final = self.position.z
var turn = 90.0
var current = []
var solution = [2]
var correct = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $"../Arrows".visible:
		if !initial:
			solution = [1-int($"../Arrows".flip_h), int($"../Arrows".flip_h), 1-int($"../Arrows".flip_h), int($"../Arrows".flip_h), int($"../Arrows".flip_h)]
			if !$"../Arrows".flip_h:
				solution.reverse()
			$Moving.playing = true
			initial = true
		
		final = max(self.position.z - delta, 4.8)
		self.position.z = max(self.position.z - delta, 4.8)
		$"../SouthWall".texture = holewall
		
		if final == 4.8:
			$Moving.playing = false
	if correct && !$"../Switch/SwitchArt".flip_v && $"../LockCheck".position == Vector3(0,0,0):
		$"../HiddenButton".visible = true
	else:
		$"../HiddenButton".visible = false

func _on_left_turner_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event.is_action_pressed("Clicky") && Input.is_action_just_pressed("Clicky") && Input.is_action_pressed("LockVision"):
		turn -= 90.0
		if solution != current:
			current.append(0)
		if len(current) == 5 && current != solution:
			current = []
			$Wrong.play()
		elif current == solution && !correct:
			correct = true
			$"../NoteHolder".visible = true
			$Correct.play()
		$LeftTurner/Tick.play()

func _on_right_turner_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event.is_action_pressed("Clicky") && Input.is_action_just_pressed("Clicky") && Input.is_action_pressed("LockVision"):
		turn += 90.0
		if solution != current:
			current.append(1)
		if len(current) == 5 && current != solution:
			current = []
			$Wrong.play()
		elif current == solution && !correct:
			correct = true
			$"../NoteHolder".visible = true
			$Correct.play()
		$RightTurner/Tick.play()

func _physics_process(delta: float) -> void:
	$Crank.rotation_degrees.z = lerp($Crank.rotation_degrees.z, turn, 0.1)
		

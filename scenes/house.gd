extends Sprite3D

var timer = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if self.position.y > -12:
		self.position.x = sin(timer)
		self.position.y = 44-(timer/50.0)
		timer += delta*100.0
	else:
		$"../Rublee".emitting = false
		$"../Rublee2".emitting = false
		$"../Rublee3".emitting = false
		

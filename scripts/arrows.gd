extends Sprite3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.flip_h = bool(randi_range(0,1))
	self.flip_v = bool(randi_range(0,1))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

extends Node3D

var holewall = preload("res://assets/used/images/ventwallwithhole.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $"../Arrows".visible:
		if self.position.z != 4.8:
			self.position.z = max(self.position.z - delta, 4.8)
			$"../SouthWall".texture = holewall

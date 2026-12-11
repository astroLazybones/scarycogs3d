extends Node3D

# yes i used a position as a boolean no i dont care if this is a bad idea

# entry
func _on_uno_mouse_entered() -> void:
	if self.position.x == 0:
		self.position.x = 1

func _on_dos_mouse_entered() -> void:
	if self.position.x == 0:
		self.position.x = 1

func _on_tres_mouse_entered() -> void:
	if self.position.x == 0:
		self.position.x = 1

func _on_quatro_mouse_entered() -> void:
	if self.position.x == 0:
		self.position.x = 1

func _on_submit_mouse_entered() -> void:
	if self.position.x == 0:
		self.position.x = 1
	
func _on_clear_mouse_entered() -> void:
	if self.position.x == 0:
		self.position.x = 1
		
func _on_nob_mouse_entered() -> void:
	if self.position.x == 0:
		self.position.x = 1

# exitry
func _on_uno_mouse_exited() -> void:
	if self.position.x == 1:
		self.position.x = 0

func _on_dos_mouse_exited() -> void:
	if self.position.x == 1:
		self.position.x = 0

func _on_tres_mouse_exited() -> void:
	if self.position.x == 1:
		self.position.x = 0

func _on_quatro_mouse_exited() -> void:
	if self.position.x == 1:
		self.position.x = 0

func _on_submit_mouse_exited() -> void:
	if self.position.x == 1:
		self.position.x = 0

func _on_clear_mouse_exited() -> void:
	if self.position.x == 1:
		self.position.x = 0

func _on_nob_mouse_exited() -> void:
	if self.position.x == 1:
		self.position.x = 0

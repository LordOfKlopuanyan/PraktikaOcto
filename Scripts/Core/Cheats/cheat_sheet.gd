extends Node

func _input(event):
	if event is InputEventKey:
		if Input.is_key_pressed(KEY_F1):
			Character.energy += 1

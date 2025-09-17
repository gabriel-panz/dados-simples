extends Area3D

func _input_event(_camera, event, _event_position, _normal, _shape_idx):
	if event is InputEventScreenDrag:
		prints(event.velocity, "area")

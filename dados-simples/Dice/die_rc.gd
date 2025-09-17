class_name die_rc
extends RayCast3D

@export var opposite_face: int

func _ready() -> void:
	add_exception(owner)

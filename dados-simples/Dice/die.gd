class_name die
extends RigidBody3D

@export var die_name: String

@onready var rcs: Array[Node] = get_node("Raycasts").get_children()
@onready var _lbl: Label3D = get_node("Label3D")
var start_pos: Vector3
var throw_str: float = 30.0

signal roll_end(face_up: int)

func _ready() -> void:
	connect("sleeping_state_changed", _on_sleeping_state_changed)
	start_pos = global_position

func _move(target_pos: Vector2):
	position = Vector3(target_pos.x, position.y, target_pos.y)

func _unhandled_input(e: InputEvent) -> void:
	if e.is_action_pressed("roll"):
		_roll()
	if e is InputEventScreenTouch:
		if !e.pressed:
			start_pos = global_position
			_roll()

func _reset_state():
	if _lbl != null:
		_lbl.text = ""
	sleeping = false
	freeze = false
	transform.origin = start_pos
	linear_velocity = Vector3.ZERO
	angular_velocity = Vector3.ZERO

func _roll() -> void:
	_reset_state()
	
	#random starting rotation
	transform.basis = Basis(Vector3.RIGHT, randf_range(0, 2 * PI)) * transform.basis
	transform.basis = Basis(Vector3.UP, randf_range(0, 2 * PI)) * transform.basis
	transform.basis = Basis(Vector3.FORWARD, randf_range(0, 2 * PI)) * transform.basis

	#random throw direction
	var throw_dir = Vector3(randf_range(-1, 1), 0, randf_range(-1, 1)).normalized()
	var throw_vec = throw_dir * throw_str
	angular_velocity = throw_vec
	apply_central_impulse(throw_vec)

func _on_sleeping_state_changed() -> void:
	if !sleeping: return
	for rc in rcs:
		if rc.is_colliding():
			roll_end.emit(rc.opposite_face, die_name)
			_lbl.global_position = Vector3(
				global_position.x,
				global_position.y + 1,
				global_position.z)
			_lbl.text = String.num(rc.opposite_face)
			return

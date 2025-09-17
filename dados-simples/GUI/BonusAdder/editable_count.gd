class_name EditableCounter
extends LineEdit

@export var has_min: bool
@export var min_val: int = 0

func _ready():
	connect("text_submitted", _on_text_submitted)

var _count: int = 0

func _on_text_submitted(new_text: String):
	_count = int(new_text)
	pass

func set_value(val: int) -> void:
	_count = val
	text = String.num(_count)

func add() -> void:
	_count += 1
	text = String.num(_count)

func subtract() -> void:
	if has_min && _count <= min_val: return
	_count -= 1
	text = String.num(_count)

func clear_counter() -> void:
	_count = 0
	text = "0"
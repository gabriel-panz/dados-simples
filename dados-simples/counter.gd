class_name counter
extends Label

var _count: int = 0

func set_value(val: int) -> void:
	_count = val
	text = String.num(_count)

func add() -> void:
	_count += 1
	text = String.num(_count)

func subtract() -> void:
	if _count <= 0: return
	_count -= 1
	text = String.num(_count)

func clear() -> void:
	_count = 0
	text = "0"
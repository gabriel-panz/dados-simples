class_name DiceStash
extends Control

var rows: Array[HBoxContainer]
func _ready() -> void:
	for c in get_children():
		if c is HBoxContainer:
			rows.push_back(c)

func clear():
	for d in get_dice_controls():
		d.counter_label.clear()

func get_dice_controls() -> Array[dice_adder]:
	var res: Array[dice_adder]
	for r in rows:
		for c in r.get_children():
			if c is dice_adder:
				res.push_back(c)
	return res

func get_bonus_controls() -> bonus_adder:
	for r in rows:
		for c in r.get_children():
			if c is bonus_adder:
				return c
	return null

func update_label(key: String, value: int) -> void:
	for c in get_dice_controls():
		if c.represented_die_name == key:
			c.counter_label.set_value(value)
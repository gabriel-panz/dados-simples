class_name history
extends Control

@onready var _history_list: VBoxContainer = get_node("PanelContainer/VBoxContainer/ScrollContainer/Items")
@onready var _history_item: PackedScene = preload("res://History/HistoryItem.tscn")


func log(sum: int, rolled_dice: Dictionary) -> void:
	var roll = ""
	var result = ""
	for k in rolled_dice:
		var c = rolled_dice[k].size()
		if c > 0:
			roll += String.num(c) + k + " + "
			for val in rolled_dice[k]:
				result += String.num(val) + " + "
	roll = roll.left(roll.length() - 2)
	result = result.left(result.length() - 2)
	var l: Label = _history_item.instantiate()

	l.text = roll + " >> " + result + " = " + String.num(sum)
	_history_list.add_child(l)

class_name MacroStash
extends ScrollContainer

var cat: CategoryData
@onready var macro_item_tscn: PackedScene = preload("res://Macros/MacroItem/macro_stash_item.tscn")
@onready var list: VBoxContainer = get_node("List")
@onready var header: HBoxContainer = get_node("List/Header")

func load():
	if cat == null:
		return

	header.get_node("Label").text = cat.name
	for idx in range(1, list.get_child_count()):
		list.get_child(idx).queue_free()

	for m in cat.macros:
		var i = macro_item_tscn.instantiate() as MacroStashItem
		i.data = m
		list.add_child(i)

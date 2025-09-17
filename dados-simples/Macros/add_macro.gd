extends Button

@onready var macro_editor = %MacroAdder
@onready var macro_item: PackedScene = preload("res://Macros/MacroItem/macro_item.tscn")
@onready var macro_list: VBoxContainer = %MacroList

func _pressed():
	macro_editor._open(self)

func save(macro_name: String, val: Dictionary) -> void:
	var i = macro_item.instantiate() as MacroItem
	i.roll_value = val
	i.macro_name = macro_name
	macro_list.add_child(i)
class_name CategoryEditor
extends PanelContainer

var save_to: Control
var loaded_data: CategoryData = null

@onready var cancel_btn: Button = get_node("VBoxContainer/HBoxContainer/Cancel")
@onready var save_btn: Button = get_node("VBoxContainer/HBoxContainer/Save")
@onready var name_input: LineEdit = get_node("VBoxContainer/NameInput/Input")
@onready var macro_list: VBoxContainer = %MacroList
@onready var macro_item_tscn: PackedScene = preload("res://Macros/MacroItem/macro_item.tscn")

func _ready():
	if loaded_data != null:
		if !loaded_data.name.is_empty():
			name_input.text = loaded_data.name
		if loaded_data.macros.size() > 0:
			for m in loaded_data.macros:
				var i = macro_item_tscn.instantiate() as MacroItem
				i.macro_name = m.name
				i.roll_value = m.rolls
				macro_list.add_child(i)
	else:
		loaded_data = CategoryData.new("Name")

	save_btn.connect("pressed", _save_category)
	cancel_btn.connect("pressed", _cancel)

func _cancel():
	get_parent().close_category_editor()

func _save_category():
	if name_input.text.is_empty(): return

	var macros: Array[MacroData] = []
	for c in macro_list.get_children():
		if c is MacroItem:
			macros.push_back(MacroData.new(loaded_data.id, c.macro_name, c.roll_value))

	save_to.save_category(loaded_data.id, name_input.text, macros)

	var p = get_parent()
	p.close_category_editor()
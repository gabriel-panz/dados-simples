class_name MacroItem
extends HBoxContainer

var macro_name: String = "Macro"
var roll_value: Dictionary

@onready var macro_editor: PackedScene = load("res://Macros/macro_editor.tscn")
@onready var macro_name_label: Label = get_node("Name")
@onready var rich_label: RichTextLabel = get_node("RichTextLabel")
@onready var delete_btn: Button = get_node("Delete")
@onready var edit_btn: Button = get_node("Edit")

func _ready():
	update_label()
	macro_name_label.text = macro_name
	delete_btn.connect("pressed", _delete)
	edit_btn.connect("pressed", _edit)

func _edit() -> void:
	var i = macro_editor.instantiate() as MacroEditor
	i.visible = false
	add_sibling(i)
	i.rich_label.text = rich_label.text
	i.macro_name_input.text = macro_name
	i.pre_roll = roll_value
	i._open(self)

func _delete() -> void:
	queue_free()

func update_label() -> void:
	var txt = ""
	for k in roll_value:
		if roll_value[k] > 0:
			txt += String.num(roll_value[k]) + k + " + "
	txt = txt.left(txt.length() - 3)
	rich_label.text = txt

func save(m_name: String, val: Dictionary) -> void:
	roll_value = val
	macro_name = m_name
	macro_name_label.text = macro_name
	update_label()
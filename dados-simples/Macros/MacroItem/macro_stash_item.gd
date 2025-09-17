class_name MacroStashItem
extends HBoxContainer

var data: MacroData

@onready var macro_name_label: Label = get_node("Name")
@onready var rich_label: RichTextLabel = get_node("RichTextLabel")
@onready var add_btn: Button = get_node("Add")

func _ready():
	update_label()
	macro_name_label.text = data.name
	add_btn.connect("pressed", add_to_roll)

func add_to_roll() -> void:
	get_node("/root/ThrowBox").add_dice_from_dict(data.rolls)

func update_label() -> void:
	var txt = ""
	for k in data.rolls:
		if data.rolls[k] > 0:
			txt += String.num(data.rolls[k]) + k + " + "
	txt = txt.left(txt.length() - 3)
	rich_label.text = txt

class_name MacroEditor
extends VBoxContainer

var caller: Control

@onready var dice_stash: DiceStash = %DiceStash
@onready var rich_label: RichTextLabel = get_node("HBoxContainer/RichTextLabel")
@onready var close_btn: Button = get_node("HBoxContainer/Close")
@onready var clear_btn: Button = get_node("HBoxContainer/Clear")
@onready var save_btn: Button = get_node("HBoxContainer/Save")

@onready var macro_name_input: LineEdit = get_node("HBoxContainer2/LineEdit")

var pre_roll: Dictionary = {
	"D4": 0,
	"D6": 0,
	"D8": 0,
	"D10": 0,
	"D12": 0,
	"D20": 0,
	"D100": 0,
	}

func _ready() -> void:
	update_label()
	if dice_stash != null:
			for c in dice_stash.get_dice_controls():
				c.connect("add_die", _on_add_die)
				c.connect("remove_die", _on_remove_die)
	save_btn.connect("pressed", save_macro)
	clear_btn.connect("pressed", _clear)
	close_btn.connect("pressed", _close)

func _open(c: Control):
	caller = c
	caller.visible = false
	visible = true
	for k in pre_roll:
		if pre_roll[k] != 0:
			dice_stash.update_label(k, pre_roll[k])

func _close():
	visible = false
	caller.visible = true
	_clear()

func _clear():
	macro_name_input.text = ""
	pre_roll = {
		"D4": 0,
		"D6": 0,
		"D8": 0,
		"D10": 0,
		"D12": 0,
		"D20": 0,
		"D100": 0,
	}
	update_label()
	dice_stash.clear()

func save_macro() -> void:
	if macro_name_input.text.is_empty(): return
	var empty = true;
	for k in pre_roll:
		if pre_roll[k] != 0:
			empty = false
	if empty: return

	caller.save(macro_name_input.text, pre_roll)
	_close()

func _on_add_die(die_name: String) -> void:
	pre_roll[die_name] += 1
	update_label()

func _on_remove_die(die_name: String) -> void:
	if pre_roll[die_name] > 0:
		pre_roll[die_name] -= 1
	update_label()

# rich label
func update_label() -> void:
	var txt = ""
	for k in pre_roll:
		if pre_roll[k] > 0:
			txt += String.num(pre_roll[k]) + k + " + "
	txt = txt.left(txt.length() - 3)
	rich_label.text = txt
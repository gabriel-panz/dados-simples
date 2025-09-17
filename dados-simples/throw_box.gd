extends Node3D

var dice_scenes: Dictionary = {
	"D4": preload("res://Dice/D4/d4.tscn"),
	"D6": preload("res://Dice/D6/d6.tscn"),
	"D8": preload("res://Dice/D8/d8.tscn"),
	"D10": preload("res://Dice/D10/d10.tscn"),
	"D12": preload("res://Dice/D12/d12.tscn"),
	"D20": preload("res://Dice/D20/d20.tscn"),
	"D100": "",
}

@onready var category_menu: PackedScene = preload("res://Macros/macro_menu.tscn")

var rolls_label_no_bonus: String
@onready var rolls_label: Label = %RollResultLabel
@onready var sum_label: Label = %RollSumLabel
@onready var dice_stash: Control = %DiceStash
@onready var dice: Node3D = get_node("Dice")
@onready var _history: history = %History

var dice_spawns: Dictionary
var _bonus: int = 0
var pre_roll: Dictionary = {
	"D4": 0,
	"D6": 0,
	"D8": 0,
	"D10": 0,
	"D12": 0,
	"D20": 0,
	"D100": 0,
	}

var _sum: int = 0
var _all_rolls: Dictionary = {
	"D4": [],
	"D6": [],
	"D8": [],
	"D10": [],
	"D12": [],
	"D20": [],
	"D100": [],
	}

func _all_rolls_has_any() -> bool:
	for i in _all_rolls:
		if _all_rolls[i].size() > 0:
			return true
	return false

func _ready() -> void:
	dice_spawns["D4"] = get_node("Spawns/D4Spawn")
	dice_spawns["D6"] = get_node("Spawns/D6Spawn")
	dice_spawns["D8"] = get_node("Spawns/D8Spawn")
	dice_spawns["D10"] = get_node("Spawns/D10Spawn")
	dice_spawns["D12"] = get_node("Spawns/D12Spawn")
	dice_spawns["D20"] = get_node("Spawns/D20Spawn")

	if dice_stash != null:
		for c in dice_stash.get_dice_controls():
			c.connect("add_die", _on_add_die)
			c.connect("remove_die", _on_remove_die)
		dice_stash.get_bonus_controls().connect("set_bonus", _on_set_bonus)

	%Categories.load()
	%Macros.load()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if !event.pressed:
			_reset_defaults()

func _on_die_roll_end(face_up: int, die_name: String) -> void:
	_sum += face_up
	_all_rolls[die_name].push_back(face_up)
	rolls_label_no_bonus += "(" + die_name + ")" + String.num(face_up) + " + "
	rolls_label.text = rolls_label_no_bonus + String.num(_bonus)
	var final_sum = _sum + _bonus
	sum_label.text = "= " + String.num(final_sum)

func add_dice_from_dict(d: Dictionary) -> void:
	for k in d:
		if dice_scenes[k] != null:
			dice_stash.update_label(k, d[k])
			for i in d[k]:
				_on_add_die(k)

func _on_add_die(die_name: String) -> void:
	var i = dice_scenes[die_name].instantiate() as die
	dice.add_child(i)
	i.connect("roll_end", _on_die_roll_end)
	i.global_position = dice_spawns[i.die_name].global_position

	pre_roll[i.die_name] += 1

func _on_remove_die(die_name: String) -> void:
	for c in dice.get_children():
		if c is die:
			if c.die_name == die_name:
				c.queue_free()
				pre_roll[die_name] -= 1
				return

func new_dice_count_label(txt: String, n: String) -> Label3D:
	var l = Label3D.new()
	l.text = txt
	l.name = n
	l.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	l.font_size = 96
	return l

func _reset_defaults() -> void:
	if _all_rolls_has_any():
		_history.log(_sum, _all_rolls)
	rolls_label.text = ""
	rolls_label_no_bonus = ""
	sum_label.text = ""
	_sum = 0
	_all_rolls = {
		"D4": [],
		"D6": [],
		"D8": [],
		"D10": [],
		"D12": [],
		"D20": [],
		"D100": [],
	}

	pre_roll = {
		"D4": 0,
		"D6": 0,
		"D8": 0,
		"D10": 0,
		"D12": 0,
		"D20": 0,
		"D100": 0,
	}

func _clear_tray() -> void:
	for d in dice.get_children():
		d.queue_free()
	for k in pre_roll:
		pre_roll[k] = 0
	_reset_defaults()

func _on_open_history_pressed() -> void:
	if _history.visible:
		_history.visible = false
	else:
		_history.visible = true

func _on_open_category_menu_pressed() -> void:
	get_tree().change_scene_to_packed(category_menu)

func _on_use_dice_pressed():
	%DiceStash.visible = true
	%Categories.visible = false
	%Macros.visible = false

func _on_use_macros_pressed():
	%DiceStash.visible = false
	%Categories.visible = true
	%Macros.visible = false
	%Categories.load()

func _on_set_bonus(val: int):
	_bonus = val
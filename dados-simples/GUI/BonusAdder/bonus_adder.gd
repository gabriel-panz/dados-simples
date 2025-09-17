class_name bonus_adder
extends VBoxContainer

var value: int = 0

@onready var add_button: Button = get_node("Add")
@onready var remove_button: Button = get_node("Remove")
@onready var counter_input: EditableCounter = get_node("EditableCounter")

signal set_bonus(value: int)

func _ready() -> void:
	add_button.text = "+"
	add_button.connect("pressed", _on_add_pressed)

	remove_button.text = "-"
	remove_button.connect("pressed", _on_remove_pressed)

	counter_input.connect("text_submitted", _on_text_submitted)

func _on_text_submitted() -> void:
	set_bonus.emit(value)

func _on_add_pressed() -> void:
	value += 1
	set_bonus.emit(value)
	counter_input.add()

func _on_remove_pressed() -> void:
	value -= 1
	set_bonus.emit(value)
	counter_input.subtract()

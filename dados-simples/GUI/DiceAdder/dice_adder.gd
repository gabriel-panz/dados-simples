class_name dice_adder
extends VBoxContainer

@export var represented_die_name: String
@export var die_icon: CompressedTexture2D

@onready var add_button: Button = get_node("Add")
@onready var remove_button: Button = get_node("Remove")
@onready var counter_icon: TextureRect = get_node("CounterContainer/TextureRect")
@onready var counter_label: counter = get_node("CounterContainer/Count")

signal add_die(die_name: String)
signal remove_die(die_name: String)

func _ready() -> void:
	add_button.text = "+"
	add_button.connect("pressed", _on_add_pressed)

	remove_button.text = "-"
	remove_button.connect("pressed", _on_remove_pressed)

	counter_icon.texture = die_icon

func _on_add_pressed() -> void:
	add_die.emit(represented_die_name)
	counter_label.add()

func _on_remove_pressed() -> void:
	remove_die.emit(represented_die_name)
	counter_label.subtract()

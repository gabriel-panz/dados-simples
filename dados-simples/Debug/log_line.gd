class_name LogLine
extends HBoxContainer

var text: String

func _ready():
	get_node("Label").text = text
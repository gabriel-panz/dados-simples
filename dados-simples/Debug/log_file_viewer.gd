class_name LogFileViewer
extends VBoxContainer

var file_name: String = ""
@onready var load_btn: Button = get_node("Load")
@onready var list: VBoxContainer = get_node("Viewer/VBoxContainer")
@onready var log_line_tscn: PackedScene = preload("res://Debug/LogLine.tscn")

func _ready():
	load_btn.connect("pressed", load_file)

func load_file():
	var file = FileAccess.open("user://logs/" + file_name, FileAccess.READ)
	if file == null: return
	while !file.eof_reached():
		var line = file.get_line()
		var i = log_line_tscn.instantiate() as LogLine
		i.text = line
		list.add_child(i)
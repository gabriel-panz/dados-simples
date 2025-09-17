extends Control

@onready var file_viewer_tscn: PackedScene = preload("res://Debug/log_file_viewer.tscn")
@onready var tab_container: TabContainer = get_node("TabContainer")

func _ready():
	var fs = DirAccess.get_files_at("user://logs/")
	for f in fs:
		var i = file_viewer_tscn.instantiate() as LogFileViewer
		i.name = f
		i.file_name = f
		tab_container.add_child(i)

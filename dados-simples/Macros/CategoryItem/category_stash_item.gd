class_name CategoryStashItem
extends HBoxContainer

var data: CategoryData
var db_service: DbService
@onready var name_label: Label = get_node("Name")
@onready var edit_btn: Button = get_node("Edit")
@onready var open_btn: Button = get_node("Open")

func _ready():
	name_label.text = data.name
	edit_btn.connect("pressed", _open_editor)
	open_btn.connect("pressed", _open_category)

func _open_editor():
	pass
	# get_node("/root/MacroMenu").open_category_editor(self)

func _open_category():
	var p = get_parent().get_parent() as CategoryStash
	p.open_macros(data.id)

func delete() -> void:
	db_service.delete_category(data.id)
	queue_free()

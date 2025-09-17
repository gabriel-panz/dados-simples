class_name CategoryItem
extends HBoxContainer

var data: CategoryData
var db_service: DbService
@onready var name_label: Label = get_node("Name")
@onready var edit_btn: Button = get_node("Edit")

func _ready():
	name_label.text = data.name
	edit_btn.connect("pressed", _open_editor)

func _open_editor():
	get_node("/root/MacroMenu").open_category_editor(self)

func save_category(cat_id: int, new_cat_name: String, new_macros: Array[MacroData]):
	data.id = cat_id
	data.name = new_cat_name
	name_label.text = new_cat_name
	data.macros = new_macros
	if db_service.update_category(data) == null:
		print("error saving")

func delete() -> void:
	db_service.delete_category(data.id)
	queue_free()

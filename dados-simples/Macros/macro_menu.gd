extends Control

@onready var db_service: DbService = get_node("DbService")
@onready var category_menu = get_node("CategoryMenu")
@onready var categories = get_node("CategoryMenu/VBoxContainer/Categories")
@onready var category_tscn: PackedScene = preload("res://Macros/CategoryItem/category_item.tscn")
@onready var editor_tscn: PackedScene = preload("res://Macros/CreateCategory/create_category.tscn")

var editor: CategoryEditor

func _ready():
	var all_categories = db_service.get_categories()
	for c in all_categories:
		var i = category_tscn.instantiate() as CategoryItem
		i.data = c
		i.db_service = db_service
		categories.add_child(i)

func _on_add_new_pressed():
	var e = editor_tscn.instantiate() as CategoryEditor
	e.save_to = self
	add_child(e)
	editor = e
	category_menu.visible = false

func open_category_editor(c: CategoryItem):
	var e = editor_tscn.instantiate() as CategoryEditor
	var data = db_service.get_category(c.data.id)
	e.save_to = c
	e.loaded_data = data
	add_child(e)
	editor = e
	category_menu.visible = false

func close_category_editor():
	editor.visible = false
	editor.queue_free()
	category_menu.visible = true

func save_category(cat_id: int, category_name: String, macros: Array[MacroData]):
	var i = category_tscn.instantiate() as CategoryItem
	var data = CategoryData.new(category_name, cat_id, macros)
	i.data = data
	i.db_service = db_service
	categories.add_child(i)
	db_service.insert_category(data)

func _on_back_pressed():
	get_tree().change_scene_to_file("res://throw_box.tscn")

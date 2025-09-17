class_name CategoryStash
extends ScrollContainer

@onready var db_service = %DbService
@onready var categories = get_node("List")
@onready var category_item_tscn: PackedScene = preload("res://Macros/CategoryItem/category_stash_item.tscn")

func load():
	for child in categories.get_children():
		child.queue_free()

	var all_categories = db_service.get_categories()
	for c in all_categories:
		var i = category_item_tscn.instantiate() as CategoryStashItem
		i.data = c
		i.db_service = db_service
		categories.add_child(i)

func open_macros(cat_id: int):
	var c = db_service.get_category(cat_id)
	var m = get_parent().get_node("Macros")
	m.cat = c
	m.load()
	visible = false
	m.visible = true

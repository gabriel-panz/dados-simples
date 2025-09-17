extends Control

@onready var db_service: DbService = get_node("DbService")

func _on_insert_pressed():
	var c = CategoryData.new(%CatName.text)
	var m = MacroData.new(int(%CatId.text), "macro", {
		"D4": 1,
		"D6": 1,
		"D8": 1,
		"D10": 1,
		"D12": 1,
		"D20": 1,
		"D100": 1,
	})
	var ms: Array[MacroData] = [m]
	c.macros = ms
	db_service.insert_category(c)
	if c != null:
		prints("inserted: ", c.id, c.name)

func _on_get_pressed():
	var r = get_one()
	if r != null:
		prints("result: ", r.id, r.name)
		print("macros: ")
		for m in r.macros:
			prints(m.id, m.name, m.rolls)

func get_one() -> CategoryData:
	return db_service.get_category(int(%CatId.text))

func _on_all_pressed():
	var r = db_service.get_categories()
	prints("results: ", r.size())
	for i in r:
		prints("	", i.id, ": ", i.name)

func _on_update_pressed():
	var c = get_one()
	c.name = %CatName.text
	for m in c.macros:
		m.name = "updated"
		m.rolls["D10"] += 1
	c.macros.push_back(MacroData.new(c.id, "upserted", {"D4": 1, "D6": 1, "D8": 1, "D10": 1, "D12": 1, "D20": 1, "D100": 1}))

	var res = db_service.update_category(c)
	if res != null:
		prints("updated", res.id, res.name)

func _on_delete_pressed():
	db_service.delete_category(int(%CatId.text))
	print("deleted")

func _on_insert_macro_pressed():
	var m = MacroData.new(int(%CatId.text), "macro", {
		"D4": 2,
		"D6": 2,
		"D8": 2,
		"D10": 2,
		"D12": 2,
		"D20": 2,
		"D100": 2,
	})

	db_service.insert_macros(m.id_category, [m])


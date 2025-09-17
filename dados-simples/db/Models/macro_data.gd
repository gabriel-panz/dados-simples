class_name MacroData

func _init(cat_id: int, macro_name: String = "Macro", roll_value: Dictionary = {}):
	id_category = cat_id
	name = macro_name
	rolls = roll_value

var id: int = 0
var id_category: int = 0
var name: String = "Macro"
var rolls: Dictionary

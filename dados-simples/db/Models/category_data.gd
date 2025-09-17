class_name CategoryData

var id: int = 0
var name: String = ""
var macros: Array[MacroData] = []

func _init(_name: String, _id: int = 0, _macros: Array[MacroData] = []):
    self.id = _id
    self.name = _name
    self.macros = _macros
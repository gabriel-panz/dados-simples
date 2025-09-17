extends Button

@onready var stash: DiceStash = %DiceStash
@onready var throw_box: Node3D = get_node("/root/ThrowBox")

func _pressed():
	stash.clear()
	throw_box._clear_tray()

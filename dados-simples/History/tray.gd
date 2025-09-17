class_name tray
extends Container

@export var drawer: Container
@onready var _arrow: TextureRect = get_node("Desc/TextureRect")

func close() -> void:
	drawer.visible = false
	_arrow.flip_v = false
	# var t = create_tween()
	# t.tween_property(self, "position", Vector2(0, 0), 0.2)
	# t.tween_property(drawer, "modulate", Color.TRANSPARENT, 0.2)
	# t.tween_callback(func(): drawer.visible = false)
	# t.tween_callback(func(): moving = false)

func open() -> void:
	drawer.visible = true
	_arrow.flip_v = true
	# drawer.visible = true
	# var t = create_tween()
	# t.tween_property(self, "position", Vector2(0, -1043), 0.2)
	# t.tween_property(drawer, "modulate", Color.WHITE, 0.2)
	# t.tween_callback(func(): moving = false)

func _gui_input(event):
	if event is InputEventScreenDrag:
		if event.velocity.y >= 300.0 && abs(event.velocity.y) > abs(event.velocity.x):
			open()
		elif event.velocity.y <= -300.0 && abs(event.velocity.y) > abs(event.velocity.x):
			close()

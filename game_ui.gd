extends Control

@onready var arena_view: ArenaView = %"Arena View"

func _ready() -> void:
	for child in find_children("*", "Upgrade", true):
		arena_view.connect_upgrade(child)
		print(child.name)

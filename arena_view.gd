extends SubViewport
class_name ArenaView

@onready var arena: Arena = %Arena

func connect_upgrade(upgrade):
	upgrade.upgrade.connect(arena.upgrade)

func _physics_process(_delta: float) -> void:
	size_2d_override = Vector2.ONE * arena.size

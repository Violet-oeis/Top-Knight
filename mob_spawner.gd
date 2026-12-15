extends Node2D
@onready var timer: Timer = $Timer

var item_scenes = [
	preload("res://flytrap.tscn"),
	preload("res://ghost.tscn"),
]

@export var rate: float = 1:
	set(value):
		rate = value
		timer.wait_time = 1.0/rate

@export var target_for_movement: Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.timeout.connect(_on_timeout)

func _on_timeout():
	if get_children().size() < 100:
		var random_mob: PackedScene = item_scenes.pick_random()
		var mob_instance: Mob = random_mob.instantiate()
		mob_instance.target_for_movement = target_for_movement
		add_child(mob_instance)

		var viewport_size := get_viewport_rect().size

		var random_position := Vector2(0.0, 0.0)
		random_position.x = randf_range(0, viewport_size.x)
		random_position.y = randf_range(0, viewport_size.y)
		mob_instance.position = random_position

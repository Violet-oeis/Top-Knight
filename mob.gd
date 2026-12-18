extends RigidBody2D
class_name Mob

var target_for_movement: Node2D
@export var game_resource: PackedScene
var speed = 100
@export var sprite: AnimatedSprite2D
@onready var mob_spawner = get_parent()

func _physics_process(delta: float) -> void:
	move(delta)

func move(delta: float):
	linear_velocity = lerp(
		linear_velocity,
		speed * position.direction_to(target_for_movement.position),
		delta
	)
	
	if linear_velocity.angle() > PI/2 or linear_velocity.angle() < -PI/2:
		sprite.flip_h = true
	else:
		sprite.flip_h = false
	

func damage():
	queue_free()
	if game_resource: 
		var drop: GameResource = game_resource.instantiate()
		drop.position = position
		get_parent().add_child(drop)

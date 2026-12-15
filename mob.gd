extends RigidBody2D
class_name Mob

var target_for_movement: Node2D
var speed = 100
@export var sprite: AnimatedSprite2D

func _physics_process(delta: float) -> void:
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
	name = "deleted: " + name
	#print(name)
	queue_free()

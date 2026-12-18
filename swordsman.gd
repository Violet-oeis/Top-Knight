extends RigidBody2D
class_name Swordsman

@onready var pin_joint_2d: PinJoint2D = $PinJoint2D

@onready var greatsword_point: Sprite2D = $Sword/GreatswordPoint
@onready var greatsword_point_pos_zero: Vector2 = greatsword_point.position

@onready var greatsword_collider: CollisionShape2D = $Sword/GreatswordCollider
@onready var greatsword_collider_pos_zero: Vector2 = greatsword_collider.position
@onready var greatsword_collider_size_zero: Vector2 = greatsword_collider.shape.size

@onready var greatsword_section: Sprite2D = $Sword/GreatswordSection
@onready var greatsword_section_pos_zero: Vector2 = greatsword_section.position
@onready var greatsword_section_size_zero: Vector2 = greatsword_section.region_rect.size

@onready var greatsword_shine: Sprite2D = $Sword/GreatswordShine

@onready var head: AnimatedSprite2D = $Head
@onready var sword: RigidBody2D = $Sword
@onready var body: AnimatedSprite2D = $Body

@onready var area_2d: Area2D = $Area2D


var movement_speed = 0
var spin_speed = 0
var blade_length = 0

func _physics_process(_delta: float) -> void:
	rotation = 0
	pin_joint_2d.motor_target_velocity = spin_speed
	linear_velocity = linear_velocity.normalized() * movement_speed

	greatsword_point.position = greatsword_point_pos_zero + Vector2.DOWN * blade_length
	
	greatsword_collider.position = greatsword_collider_pos_zero + Vector2.DOWN * blade_length / 2.0
	greatsword_collider.shape.size = greatsword_collider_size_zero + Vector2.RIGHT * blade_length
	
	greatsword_section.position = greatsword_section_pos_zero + Vector2.DOWN * blade_length / 2.0
	greatsword_section.region_rect.size = greatsword_section_size_zero + Vector2.DOWN * blade_length
	
	if blade_length > 20:
		greatsword_shine.visible = true
	
	var sword_angle: float = sword.rotation
	if sword_angle > PI * 3.0/4.0 or sword_angle < - PI * 3.0/4.0:
		head.play("look north")
		body.play("look north")
	elif sword_angle <= PI * 3.0/4.0 and sword_angle >= PI / 4.0:
		head.play("look west")
		body.play("look west")
	elif sword_angle < PI / 4.0 and sword_angle > -PI / 4.0:
		head.play("look south")
		body.play("look south")
	elif sword_angle >= -PI * 3.0/4.0 and sword_angle <= -PI / 4.0:
		head.play("look east")
		body.play("look east")
		
	for object in sword.get_colliding_bodies():
		if object is Mob:
			object.damage()
	for object in area_2d.get_overlapping_areas():
		if object is GameResource:
			object.collect()

func  _process(_delta: float) -> void:
	pass

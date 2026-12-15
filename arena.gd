extends Node2D
class_name Arena

@onready var label: Label = $VBoxContainer/Label
@onready var label_2: Label = $VBoxContainer/Label2
@onready var label_3: Label = $VBoxContainer/Label3
@onready var label_4: Label = $VBoxContainer/Label4
@onready var label_5: Label = $VBoxContainer/Label5
@onready var label_6: Label = $VBoxContainer/Label6

@onready var east_wall: CollisionShape2D = $walls/EastWall
@onready var south_wall: CollisionShape2D = $walls/SouthWall
@onready var west_wall: CollisionShape2D = $walls/WestWall
@onready var north_wall: CollisionShape2D = $walls/NorthWall


@onready var swordsman: Swordsman = $Swordsman
@onready var monster_spawner: Node2D = $MonsterSpawner


var level: int = 0
var test = 0
var size: int = 256

func upgrade(upgrade_name: UpgradeAffect.AffectType, value: float):
	match upgrade_name:
		UpgradeAffect.AffectType.Test: 
			test += value
			label.text = "Test: %d" % test
		UpgradeAffect.AffectType.SpinSpeed: 
			swordsman.spin_speed += value
			label_2.text = "Spinnnny: %d" % swordsman.spin_speed
		UpgradeAffect.AffectType.BladeLength: 
			swordsman.blade_length += value
			label_3.text = "Blade: %d" % swordsman.blade_length
		UpgradeAffect.AffectType.MoveSpeed: 
			swordsman.movement_speed += value
			label_4.text = "Movement: %d" % swordsman.movement_speed
		UpgradeAffect.AffectType.SpawnRate: 
			monster_spawner.rate += value
			label_5.text = "Monster Spawn: %d" % monster_spawner.rate
		UpgradeAffect.AffectType.ArenaSize: 
			size += value
			label_6.text = "Arena Size: %d" % size

func _physics_process(_delta: float) -> void:
	west_wall.position = Vector2(-size/2.0, size/2.0)
	west_wall.shape.size = Vector2(size, size*2.0)
	
	north_wall.position = Vector2(size/2.0, -size/2.0)
	north_wall.shape.size = Vector2(size*2.0, size)
	
	east_wall.position = Vector2(size * 1.5, size * 0.5)
	east_wall.shape.size = Vector2(size, size*2.0)
	
	south_wall.position = Vector2(size * 0.5, size * 1.5)
	south_wall.shape.size = Vector2(size*2.0, size)
	
	

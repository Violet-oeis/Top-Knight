extends HBoxContainer
class_name Upgrade

@onready var button: Button = $Button

@export var upgrade_name: String
@export var affects: Array[UpgradeAffect]
@export var cost_graph: Curve

var level: int = 0

signal upgrade(_upgrade_name: String, _value: float)

func _on_upgrade_button_up() -> void:
	level += 1
	for affect in affects:
		if level <= affect.value_graph.max_domain:
			upgrade.emit(affect.value_name, affect.value_graph.sample(level))

func _ready() -> void:
	button.text = upgrade_name

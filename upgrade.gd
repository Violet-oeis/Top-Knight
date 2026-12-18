extends HBoxContainer
class_name Upgrade

@onready var button: Button = $Button

@export var upgrade_name: String
@export var affects: Array[UpgradeAffect]
@export var cost_type: GameResourceTracker.GameResourceType
@export var cost_graph: Curve
@onready var cost: Label = $Cost

var level: int = 0

signal upgrade(_upgrade_name: String, _value: float)

func _on_upgrade_button_up() -> void:
	if cost_graph and level+1 <= cost_graph.max_domain and GameResourceTracker.spend(cost_type, cost_graph.sample(level+1)):
		level += 1
		for affect in affects:
			if level <= affect.value_graph.max_domain:
				upgrade.emit(affect.value_name, affect.value_graph.sample(level))

func _ready() -> void:
	button.text = upgrade_name

func _process(_delta: float) -> void:
	if cost_graph and cost_graph.max_domain > level:
		cost.text = "Cost: %d" % cost_graph.sample(level + 1)
	else:
		cost.text = "MAX"
	

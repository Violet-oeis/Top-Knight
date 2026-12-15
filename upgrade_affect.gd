extends Resource
class_name UpgradeAffect

enum AffectType {
	Test,
	SpinSpeed,
	BladeLength,
	MoveSpeed,
	SpawnRate,
	ArenaSize,
}

@export var value_name: AffectType
@export var value_graph: Curve

extends Node
class_name GameResourceTracker

enum GameResourceType {
	PlantSoul,
	UndeadSoul,
}

static var plant_soul = 0
static var undead_soul = 0

static func spend(type: GameResourceType, amount: int) -> bool:
	match type:
		GameResourceType.PlantSoul:
			if amount <= plant_soul:
				plant_soul -= amount
				return true
		GameResourceType.UndeadSoul:
			if amount <= undead_soul:
				undead_soul -= amount
				return true
	return false

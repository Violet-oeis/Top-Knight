extends GameResource

func collect():
	GameResourceTracker.plant_soul += 1
	queue_free()

extends GameResource

func collect():
	GameResourceTracker.undead_soul += 1
	queue_free()

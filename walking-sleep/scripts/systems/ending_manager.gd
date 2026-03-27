class_name EndingManager
extends Node
## Checks and triggers game endings

func check_for_ending() -> void:
	if MetaProgression.cure_discovered:
		_trigger_ending("golden_dawn")
	elif MetaProgression.wild_pact_route:
		_trigger_ending("wild_pact")
	elif MetaProgression.pet_ascension_route:
		_trigger_ending("pet_ascension")
	elif MetaProgression.is_town_lost():
		_trigger_ending("town_lost")


func _trigger_ending(ending_name: String) -> void:
	EventBus.ending_triggered.emit(ending_name)
	EventBus.show_notification.emit("Ending: %s" % ending_name.replace("_", " ").capitalize())

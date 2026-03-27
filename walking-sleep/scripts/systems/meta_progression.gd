extends Node
## Global game progression tracking

@export var max_humanity: float = 100.0
var town_humanity: float = 80.0

var unlocked_pets: Array = ["dog"]
var unlocked_upgrades: Array = []

var global_stamina_bonus: float = 0.0
var global_tracking_bonus: float = 0.0
var global_rescue_speed_bonus: float = 0.0

var cure_discovered: bool = false
var wild_pact_route: bool = false
var pet_ascension_route: bool = false


func advance_day() -> void:
	_decay_humanity()
	_check_campaign_events()
	RelationshipSystem.decay_all_relations()


func increase_humanity(amount: float) -> void:
	town_humanity = clampf(town_humanity + amount, 0.0, max_humanity)
	EventBus.town_humanity_changed.emit(town_humanity)


func decrease_humanity(amount: float) -> void:
	town_humanity = clampf(town_humanity - amount, 0.0, max_humanity)
	EventBus.town_humanity_changed.emit(town_humanity)


func _decay_humanity() -> void:
	decrease_humanity(2.0)


func unlock_pet(pet_name: String) -> void:
	if not unlocked_pets.has(pet_name):
		unlocked_pets.append(pet_name)
		EventBus.show_notification.emit("New pet unlocked: %s" % pet_name)


func apply_upgrade(type: String, value: float) -> void:
	match type:
		"stamina": global_stamina_bonus += value
		"tracking": global_tracking_bonus += value
		"rescue_speed": global_rescue_speed_bonus += value
	unlocked_upgrades.append(type)


func _check_campaign_events() -> void:
	if town_humanity >= 95.0 and GameManager.current_day >= 20:
		cure_discovered = true
	if town_humanity <= 30.0 and GameManager.current_day >= 15:
		wild_pact_route = true
	if unlocked_pets.size() >= 5 and GameManager.current_day >= 25:
		pet_ascension_route = true


func is_town_lost() -> bool:
	return town_humanity <= 0.0

extends Node
## Handles saving and loading game state

const SAVE_PATH := "user://walking_sleep_save.json"
const SETTINGS_PATH := "user://walking_sleep_settings.json"


func save_game(data: Dictionary) -> bool:
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file == null:
		push_error("Failed to open save file: %s" % FileAccess.get_open_error())
		return false
	file.store_string(JSON.stringify(data, "\t"))
	return true


func load_game() -> Dictionary:
	if not FileAccess.file_exists(SAVE_PATH):
		return {}
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		return {}
	var json := JSON.new()
	var error := json.parse(file.get_as_text())
	if error != OK:
		push_error("Failed to parse save file")
		return {}
	return json.data as Dictionary


func save_exists() -> bool:
	return FileAccess.file_exists(SAVE_PATH)


func delete_save() -> void:
	if FileAccess.file_exists(SAVE_PATH):
		DirAccess.remove_absolute(SAVE_PATH)


func save_settings(settings: Dictionary) -> void:
	var file := FileAccess.open(SETTINGS_PATH, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(settings, "\t"))


func load_settings() -> Dictionary:
	if not FileAccess.file_exists(SETTINGS_PATH):
		return _default_settings()
	var file := FileAccess.open(SETTINGS_PATH, FileAccess.READ)
	if file == null:
		return _default_settings()
	var json := JSON.new()
	if json.parse(file.get_as_text()) != OK:
		return _default_settings()
	return json.data as Dictionary


func _default_settings() -> Dictionary:
	return {
		"music_volume": 0.8,
		"sfx_volume": 1.0,
		"fullscreen": false,
	}


func create_save_data() -> Dictionary:
	return {
		"version": 1,
		"current_day": GameManager.current_day,
		"difficulty": GameManager.difficulty,
		"town_humanity": MetaProgression.town_humanity,
		"unlocked_pets": MetaProgression.unlocked_pets,
		"unlocked_upgrades": MetaProgression.unlocked_upgrades,
		"resources": {
			"wood": CraftingManager.wood,
			"cloth": CraftingManager.cloth,
			"herbs": CraftingManager.herbs,
			"metal": CraftingManager.metal,
		},
		"crafted_items": CraftingManager.crafted_items,
		"campaign_flags": {
			"cure_discovered": MetaProgression.cure_discovered,
			"wild_pact_route": MetaProgression.wild_pact_route,
			"pet_ascension_route": MetaProgression.pet_ascension_route,
		},
	}


func apply_save_data(data: Dictionary) -> void:
	GameManager.current_day = data.get("current_day", 1)
	GameManager.difficulty = data.get("difficulty", 1)
	MetaProgression.town_humanity = data.get("town_humanity", 80.0)
	MetaProgression.unlocked_pets = data.get("unlocked_pets", ["dog"])
	MetaProgression.unlocked_upgrades = data.get("unlocked_upgrades", [])

	var resources: Dictionary = data.get("resources", {})
	CraftingManager.wood = resources.get("wood", 0)
	CraftingManager.cloth = resources.get("cloth", 0)
	CraftingManager.herbs = resources.get("herbs", 0)
	CraftingManager.metal = resources.get("metal", 0)
	CraftingManager.crafted_items = data.get("crafted_items", {})

	var flags: Dictionary = data.get("campaign_flags", {})
	MetaProgression.cure_discovered = flags.get("cure_discovered", false)
	MetaProgression.wild_pact_route = flags.get("wild_pact_route", false)
	MetaProgression.pet_ascension_route = flags.get("pet_ascension_route", false)

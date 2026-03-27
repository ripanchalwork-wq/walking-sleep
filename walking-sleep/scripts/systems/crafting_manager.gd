extends Node
## Resource management and crafting

var wood: int = 0
var cloth: int = 0
var herbs: int = 0
var metal: int = 0

var crafted_items: Dictionary = {}

var recipes: Dictionary = {
	"tracking_collar": {"wood": 2, "metal": 1},
	"glow_lantern": {"wood": 1, "cloth": 2, "herbs": 1},
	"repellent_incense": {"herbs": 3, "cloth": 1},
	"shield_collar": {"metal": 2, "cloth": 1},
	"speed_treat": {"herbs": 2},
	"mega_meal": {"herbs": 1, "wood": 1},
	"rescue_whistle": {"metal": 3, "wood": 1},
}


func add_resource(type: String, amount: int) -> void:
	match type:
		"wood": wood += amount
		"cloth": cloth += amount
		"herbs": herbs += amount
		"metal": metal += amount
	EventBus.resource_collected.emit(type, amount)


func can_craft(item_name: String) -> bool:
	if not recipes.has(item_name):
		return false
	var cost: Dictionary = recipes[item_name]
	return wood >= cost.get("wood", 0) and cloth >= cost.get("cloth", 0) \
		and herbs >= cost.get("herbs", 0) and metal >= cost.get("metal", 0)


func craft(item_name: String) -> bool:
	if not can_craft(item_name):
		return false
	var cost: Dictionary = recipes[item_name]
	wood -= cost.get("wood", 0)
	cloth -= cost.get("cloth", 0)
	herbs -= cost.get("herbs", 0)
	metal -= cost.get("metal", 0)
	crafted_items[item_name] = crafted_items.get(item_name, 0) + 1
	EventBus.item_crafted.emit(item_name)
	return true


func get_item_count(item_name: String) -> int:
	return crafted_items.get(item_name, 0) as int


func get_resource(type: String) -> int:
	match type:
		"wood": return wood
		"cloth": return cloth
		"herbs": return herbs
		"metal": return metal
	return 0

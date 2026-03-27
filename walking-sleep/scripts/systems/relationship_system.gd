extends Node
## Tracks relationships between player's pets and NPCs

var npc_relationships: Dictionary = {}
var pet_relationships: Dictionary = {}

@export var max_relationship: int = 100
@export var daily_decay: int = 2


func register_npc(npc_id: String) -> void:
	if not npc_relationships.has(npc_id):
		npc_relationships[npc_id] = 50


func register_pet(pet_id: String) -> void:
	if not pet_relationships.has(pet_id):
		pet_relationships[pet_id] = 70


func change_npc_relation(npc_id: String, amount: int) -> void:
	if not npc_relationships.has(npc_id):
		return
	npc_relationships[npc_id] = clampi(npc_relationships[npc_id] + amount, 0, max_relationship)


func change_pet_relation(pet_id: String, amount: int) -> void:
	if not pet_relationships.has(pet_id):
		return
	pet_relationships[pet_id] = clampi(pet_relationships[pet_id] + amount, 0, max_relationship)


func get_npc_relation(npc_id: String) -> int:
	return npc_relationships.get(npc_id, 0) as int


func get_pet_relation(pet_id: String) -> int:
	return pet_relationships.get(pet_id, 0) as int


func is_best_friend(npc_id: String) -> bool:
	return get_npc_relation(npc_id) >= 90


func is_pet_fully_loyal(pet_id: String) -> bool:
	return get_pet_relation(pet_id) >= 95


func decay_all_relations() -> void:
	for npc_id: String in npc_relationships:
		npc_relationships[npc_id] = clampi(npc_relationships[npc_id] - daily_decay, 0, max_relationship)
	for pet_id: String in pet_relationships:
		pet_relationships[pet_id] = clampi(pet_relationships[pet_id] - daily_decay, 0, max_relationship)

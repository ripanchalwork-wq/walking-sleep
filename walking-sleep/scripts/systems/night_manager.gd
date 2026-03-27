extends Node
## Manages night phase - NPC transformation, zombie spawning, hazards

var npc_list: Array[Node] = []
var spawned_zombies: Array[Node] = []
var night_active: bool = false

const ZOMBIE_SCENE := preload("res://scenes/enemies/zombie.tscn")


func _ready() -> void:
	EventBus.night_started.connect(_on_night_started)
	EventBus.day_started.connect(_on_day_started)


func _on_night_started() -> void:
	night_active = true
	transform_npcs()


func _on_day_started() -> void:
	night_active = false
	restore_all_humans()
	GameManager.advance_day()
	MetaProgression.advance_day()


func transform_npcs() -> void:
	for npc: Node in npc_list:
		if not is_instance_valid(npc):
			continue
		if npc.has_method("get_corruption_level") and npc.get_corruption_level() < 2:
			continue
		var spawn_pos: Vector2 = npc.global_position
		npc.visible = false
		npc.set_process(false)
		npc.set_physics_process(false)
		_spawn_zombie(spawn_pos, npc)


func _spawn_zombie(pos: Vector2, owner_npc: Node) -> void:
	var zombie: Node = ZOMBIE_SCENE.instantiate()
	get_tree().current_scene.add_child(zombie)
	zombie.global_position = pos
	if zombie.has_method("set_owner_reference"):
		zombie.set_owner_reference(owner_npc)
	spawned_zombies.append(zombie)
	EventBus.zombie_spawned.emit(zombie)


func restore_all_humans() -> void:
	for zombie: Node in spawned_zombies:
		if not is_instance_valid(zombie):
			continue
		if zombie.has_method("get_owner_reference"):
			var npc: Node = zombie.get_owner_reference()
			if is_instance_valid(npc):
				npc.global_position = zombie.global_position
				npc.visible = true
				npc.set_process(true)
				npc.set_physics_process(true)
		zombie.queue_free()
	spawned_zombies.clear()


func register_npc(npc: Node) -> void:
	if not npc_list.has(npc):
		npc_list.append(npc)

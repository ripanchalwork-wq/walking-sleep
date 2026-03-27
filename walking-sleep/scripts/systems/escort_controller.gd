class_name EscortController
extends Node2D
## Manages NPC escort back to safety

@export var follow_speed: float = 45.0
@export var follow_distance: float = 60.0
@export var stop_distance: float = 20.0
@export var panic_distance: float = 120.0

var follow_target: Node2D = null
var is_escorting: bool = false
var safe_home_position: Vector2 = Vector2.ZERO
var _escort_npc: CharacterBody2D = null


func start_escort(npc: CharacterBody2D, target_pet: Node2D, home_pos: Vector2) -> void:
	_escort_npc = npc
	follow_target = target_pet
	safe_home_position = home_pos
	is_escorting = true
	EventBus.escort_started.emit(npc, target_pet)


func _physics_process(delta: float) -> void:
	if not is_escorting or _escort_npc == null:
		return
	_process_follow(delta)
	_check_home_reached()


func _process_follow(delta: float) -> void:
	if follow_target == null or not is_instance_valid(follow_target):
		_escort_npc.velocity = Vector2.ZERO
		return

	var dist: float = _escort_npc.global_position.distance_to(follow_target.global_position)

	if dist > panic_distance:
		_escort_npc.velocity = Vector2.ZERO
		return

	if dist > stop_distance:
		var dir: Vector2 = (_escort_npc.global_position.direction_to(follow_target.global_position))
		_escort_npc.velocity = dir * follow_speed
		_escort_npc.move_and_slide()
	else:
		_escort_npc.velocity = Vector2.ZERO


func _check_home_reached() -> void:
	var home_dist: float = _escort_npc.global_position.distance_to(safe_home_position)
	if home_dist < 25.0:
		complete_rescue()


func complete_rescue() -> void:
	is_escorting = false
	if _escort_npc != null:
		_escort_npc.velocity = Vector2.ZERO
	EventBus.escort_completed.emit(_escort_npc)
	EventBus.resident_rescued.emit(_escort_npc)
	MetaProgression.increase_humanity(5.0)

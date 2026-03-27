class_name CorruptionSystem
extends Node
## Manages NPC corruption stages (Human -> Disturbed -> Twilight -> Nightwalker -> Lost)

enum Stage { HUMAN, DISTURBED, TWILIGHT_SHIFTED, NIGHTWALKER, LOST }

@export var corruption: float = 0.0
@export var max_corruption: float = 100.0
@export var corruption_per_failed_night: float = 20.0
@export var corruption_recovery: float = 10.0

var current_stage: Stage = Stage.HUMAN
var _npc: Node = null


func _ready() -> void:
	_npc = get_parent()
	_update_stage()


func add_corruption(amount: float) -> void:
	corruption += amount
	corruption = clampf(corruption, 0.0, max_corruption)
	_update_stage()
	if _npc:
		EventBus.resident_corruption_changed.emit(_npc, current_stage)


func reduce_corruption(amount: float) -> void:
	corruption -= amount
	corruption = clampf(corruption, 0.0, max_corruption)
	_update_stage()


func on_rescue_success() -> void:
	reduce_corruption(corruption_recovery)


func on_rescue_failed() -> void:
	add_corruption(corruption_per_failed_night)


func _update_stage() -> void:
	var pct: float = corruption / max_corruption
	if pct >= 0.9:
		current_stage = Stage.LOST
	elif pct >= 0.7:
		current_stage = Stage.NIGHTWALKER
	elif pct >= 0.45:
		current_stage = Stage.TWILIGHT_SHIFTED
	elif pct >= 0.2:
		current_stage = Stage.DISTURBED
	else:
		current_stage = Stage.HUMAN


func get_corruption_level() -> int:
	return current_stage as int


func is_lost() -> bool:
	return current_stage == Stage.LOST


func should_transform_at_night() -> bool:
	return current_stage >= Stage.DISTURBED

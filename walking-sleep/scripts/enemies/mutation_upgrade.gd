class_name MutationUpgrade
extends Node
## Progressive zombie mutation system

@export var stage: int = 1
@export var max_stage: int = 4
@export var mutation_time: float = 25.0

var _timer: float = 0.0
var _zombie: CharacterBody2D = null


func _ready() -> void:
	_zombie = get_parent() as CharacterBody2D
	_timer = mutation_time


func _process(delta: float) -> void:
	if _zombie == null:
		return
	_timer -= delta
	if _timer <= 0.0:
		_upgrade_stage()
		_timer = mutation_time


func _upgrade_stage() -> void:
	if stage >= max_stage:
		return
	stage += 1
	_apply_stage_effects()
	EventBus.zombie_mutated.emit(_zombie, stage)


func _apply_stage_effects() -> void:
	if _zombie == null:
		return
	match stage:
		2:
			_zombie.walk_speed *= 1.2
			_zombie.chase_speed *= 1.3
			_zombie.detection_range *= 1.2
		3:
			_zombie.walk_speed *= 1.3
			_zombie.chase_speed *= 1.5
			_zombie.damage_per_second *= 1.5
		4:
			_zombie.walk_speed *= 1.5
			_zombie.chase_speed *= 1.8
			_zombie.attack_range *= 1.4
			EventBus.show_notification.emit("A zombie is becoming dangerously powerful!")

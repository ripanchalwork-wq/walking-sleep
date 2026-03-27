class_name PetTraining
extends Node
## Pet skill training system

@export var stamina_cost: float = 15.0
@export var loyalty_gain: float = 5.0
@export var skill_gain: int = 3
@export var fear_reduction: float = 4.0
@export var training_duration: float = 5.0

var training_active: bool = false
var training_timer: float = 0.0
var _pet_stats: Node = null  # PetStats node

# Skill levels
var tracking_skill: int = 0
var combat_skill: int = 0
var rescue_skill: int = 0

signal training_started
signal training_completed(skill_name: String)


func start_training(pet_stats: Node) -> bool:
	if training_active:
		return false
	_pet_stats = pet_stats
	if _pet_stats.stamina < stamina_cost:
		return false

	training_active = true
	training_timer = training_duration
	training_started.emit()
	return true


func _process(delta: float) -> void:
	if not training_active:
		return
	training_timer -= delta
	if training_timer <= 0.0:
		_finish_training()


func _finish_training() -> void:
	training_active = false
	if _pet_stats == null:
		return

	_pet_stats.stamina -= stamina_cost
	_pet_stats.boost_loyalty(loyalty_gain)
	_pet_stats.calm_fear(fear_reduction)

	var skill_name: String = _increase_random_skill()
	training_completed.emit(skill_name)


func _increase_random_skill() -> String:
	var r: int = randi() % 3
	match r:
		0:
			tracking_skill += skill_gain
			return "tracking"
		1:
			combat_skill += skill_gain
			return "combat"
		_:
			rescue_skill += skill_gain
			return "rescue"

class_name AbilityShieldZone
extends Node2D
## Creates a protective zone that reduces damage to nearby allies

@export var shield_radius: float = 140.0
@export var duration: float = 5.0
@export var cooldown: float = 8.0
@export var damage_reduction: float = 0.6

var active: bool = false
var _timer: float = 0.0
var _cooldown_timer: float = 0.0


func _process(delta: float) -> void:
	if _cooldown_timer > 0.0:
		_cooldown_timer -= delta

	if active:
		_timer -= delta
		if _timer <= 0.0:
			deactivate()


func activate() -> void:
	if _cooldown_timer > 0.0:
		return
	active = true
	_timer = duration
	_cooldown_timer = cooldown
	EventBus.pet_ability_used.emit(get_parent(), &"shield_zone")


func deactivate() -> void:
	active = false


func is_in_shield(pos: Vector2) -> bool:
	if not active:
		return false
	return global_position.distance_to(pos) <= shield_radius


func get_damage_multiplier() -> float:
	if active:
		return 1.0 - damage_reduction
	return 1.0


func is_ready() -> bool:
	return _cooldown_timer <= 0.0 and not active

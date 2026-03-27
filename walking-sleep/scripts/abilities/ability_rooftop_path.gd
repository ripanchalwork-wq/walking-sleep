class_name AbilityRooftopPath
extends Node
## Cat ability - temporary stealth and speed boost via rooftops

@export var speed_multiplier: float = 1.6
@export var duration: float = 4.0
@export var cooldown: float = 6.0

var active: bool = false
var _timer: float = 0.0
var _cooldown_timer: float = 0.0
var _pet: Node = null


func _ready() -> void:
	_pet = get_parent()


func _process(delta: float) -> void:
	if _cooldown_timer > 0.0:
		_cooldown_timer -= delta

	if active:
		_timer -= delta
		if _timer <= 0.0:
			deactivate()


func activate() -> void:
	if _cooldown_timer > 0.0 or _pet == null:
		return

	active = true
	_timer = duration
	_cooldown_timer = cooldown

	if "move_speed" in _pet:
		_pet.move_speed *= speed_multiplier

	var collision: Node = _pet.get_node_or_null("CollisionShape2D")
	if collision:
		collision.disabled = true

	EventBus.pet_ability_used.emit(_pet, &"rooftop_path")


func deactivate() -> void:
	active = false
	if _pet and "move_speed" in _pet:
		_pet.move_speed /= speed_multiplier

	var collision: Node = _pet.get_node_or_null("CollisionShape2D")
	if collision:
		collision.disabled = false


func is_ready() -> bool:
	return _cooldown_timer <= 0.0 and not active

class_name PetStats
extends Node
## Pet statistics - health, stamina, hunger, loyalty, fear

@export var max_health: int = 100
@export var max_stamina: int = 100
@export var max_hunger: int = 100
@export var max_loyalty: int = 100
@export var max_fear: int = 100

var health: float = 100.0
var stamina: float = 100.0
var hunger: float = 100.0
var loyalty: float = 100.0
var fear: float = 0.0

@export var hunger_decay_rate: float = 2.0
@export var stamina_recovery_rate: float = 5.0
@export var loyalty_decay_rate: float = 1.0
@export var fear_recovery_rate: float = 3.0

signal stats_changed


func _ready() -> void:
	health = float(max_health)
	stamina = float(max_stamina)
	hunger = float(max_hunger)
	loyalty = float(max_loyalty)
	fear = 0.0

	EventBus.day_started.connect(func() -> void: _is_night = false)
	EventBus.night_started.connect(func() -> void: _is_night = true)

var _is_night: bool = false


func _process(delta: float) -> void:
	if _is_night:
		update_night_stats(delta)
	else:
		update_day_stats(delta)


func update_day_stats(delta: float) -> void:
	hunger -= hunger_decay_rate * delta
	stamina += stamina_recovery_rate * delta
	loyalty -= loyalty_decay_rate * delta * 0.1
	fear -= fear_recovery_rate * delta

	_clamp_all()
	stats_changed.emit()


func update_night_stats(delta: float) -> void:
	stamina -= 4.0 * delta
	fear += 2.0 * delta

	_clamp_all()
	stats_changed.emit()

	if stamina <= 0.0:
		_apply_exhaustion()


func feed(amount: float) -> void:
	hunger += amount
	hunger = clampf(hunger, 0.0, float(max_hunger))
	EventBus.pet_stat_changed.emit(get_parent(), &"hunger", hunger)
	stats_changed.emit()


func heal(amount: float) -> void:
	health += amount
	health = clampf(health, 0.0, float(max_health))
	stats_changed.emit()


func damage(amount: float) -> void:
	health -= amount
	if health <= 0.0:
		health = 0.0
	stats_changed.emit()


func boost_loyalty(amount: float) -> void:
	loyalty += amount
	loyalty = clampf(loyalty, 0.0, float(max_loyalty))
	stats_changed.emit()


func calm_fear(amount: float) -> void:
	fear -= amount
	fear = clampf(fear, 0.0, float(max_fear))
	stats_changed.emit()


func _clamp_all() -> void:
	health = clampf(health, 0.0, float(max_health))
	stamina = clampf(stamina, 0.0, float(max_stamina))
	hunger = clampf(hunger, 0.0, float(max_hunger))
	loyalty = clampf(loyalty, 0.0, float(max_loyalty))
	fear = clampf(fear, 0.0, float(max_fear))


func _apply_exhaustion() -> void:
	var pet: Node = get_parent()
	if pet and pet.has_method("set_state"):
		pet.set_state("exhausted")


func get_stats_dict() -> Dictionary:
	return {
		"health": health,
		"stamina": stamina,
		"hunger": hunger,
		"loyalty": loyalty,
		"fear": fear,
	}

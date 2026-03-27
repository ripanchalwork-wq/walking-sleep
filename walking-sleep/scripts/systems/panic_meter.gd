class_name PanicMeter
extends Node
## Tracks town-wide panic level during night

@export var max_panic: float = 100.0
@export var panic_increase_rate: float = 2.5
@export var panic_decay_rate: float = 1.0

var current_panic: float = 0.0
var panic_level: int = 0
var _night_active: bool = false


func _ready() -> void:
	EventBus.night_started.connect(func() -> void: _night_active = true)
	EventBus.day_started.connect(_on_day_started)


func _process(delta: float) -> void:
	if not _night_active:
		return
	current_panic += panic_increase_rate * delta
	current_panic = clampf(current_panic, 0.0, max_panic)
	_update_panic_level()

	if current_panic >= max_panic:
		EventBus.max_panic_reached.emit()


func reduce_panic(amount: float) -> void:
	current_panic -= amount
	current_panic = clampf(current_panic, 0.0, max_panic)


func _on_day_started() -> void:
	_night_active = false
	current_panic = 0.0
	panic_level = 0


func _update_panic_level() -> void:
	var new_level: int = 0
	if current_panic > 75.0:
		new_level = 3
	elif current_panic > 45.0:
		new_level = 2
	elif current_panic > 20.0:
		new_level = 1

	if new_level != panic_level:
		panic_level = new_level
		EventBus.panic_level_changed.emit(panic_level)

class_name SeasonEvent
extends Node
## Random night events that modify gameplay

var current_event: String = "none"
@export var event_chance: float = 0.25


func _ready() -> void:
	EventBus.night_started.connect(_on_night_started)
	EventBus.day_started.connect(_on_day_started)


func _on_night_started() -> void:
	roll_event()


func _on_day_started() -> void:
	if current_event != "none":
		_end_event()


func roll_event() -> void:
	if randf() > event_chance:
		current_event = "none"
		return

	var r: int = randi() % 3
	match r:
		0: _start_blood_moon()
		1: _start_eclipse()
		2: _start_storm()

	EventBus.season_event_started.emit(current_event)


func _start_blood_moon() -> void:
	current_event = "blood_moon"
	EventBus.show_notification.emit("Blood Moon rises!")
	_buff_all_zombies(1.5)


func _start_eclipse() -> void:
	current_event = "eclipse"
	EventBus.show_notification.emit("Total Eclipse!")


func _start_storm() -> void:
	current_event = "storm"
	EventBus.show_notification.emit("Storm Night!")
	_slow_all_pets(0.8)


func _buff_all_zombies(mult: float) -> void:
	for z: Node in get_tree().get_nodes_in_group("zombies"):
		if z.has_method("apply_buff"):
			z.apply_buff(mult)


func _slow_all_pets(mult: float) -> void:
	for p: Node in get_tree().get_nodes_in_group("pets"):
		if "move_speed" in p:
			p.move_speed *= mult


func _end_event() -> void:
	if current_event == "storm":
		for p: Node in get_tree().get_nodes_in_group("pets"):
			if "move_speed" in p:
				p.move_speed /= 0.8
	current_event = "none"
	EventBus.season_event_ended.emit()

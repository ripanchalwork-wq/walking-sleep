class_name HazardSpawner
extends Node2D
## Spawns environmental hazards during night

@export var spawn_radius: float = 600.0
@export var spawn_interval: float = 6.0
@export var max_hazards: int = 12

var _hazard_timer: float = 0.0
var _active_hazards: Array[Node] = []
var _night_active: bool = false


func _ready() -> void:
	EventBus.night_started.connect(func() -> void: _night_active = true)
	EventBus.day_started.connect(_on_day_started)


func _process(delta: float) -> void:
	if not _night_active:
		return
	_hazard_timer -= delta
	if _hazard_timer <= 0.0:
		_spawn_random_hazard()
		_hazard_timer = spawn_interval


func _spawn_random_hazard() -> void:
	if _active_hazards.size() >= max_hazards:
		return
	var spawn_pos: Vector2 = _get_random_position()
	var hazard := _create_hazard_area(spawn_pos)
	get_tree().current_scene.add_child(hazard)
	_active_hazards.append(hazard)


func _create_hazard_area(pos: Vector2) -> Area2D:
	var hazard := Area2D.new()
	hazard.global_position = pos
	hazard.add_to_group("hazards")

	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 40.0
	shape.shape = circle
	hazard.add_child(shape)

	var sprite := Sprite2D.new()
	hazard.add_child(sprite)

	return hazard


func _get_random_position() -> Vector2:
	var angle: float = randf() * TAU
	var dist: float = randf() * spawn_radius
	return global_position + Vector2(cos(angle), sin(angle)) * dist


func _on_day_started() -> void:
	_night_active = false
	for h: Node in _active_hazards:
		if is_instance_valid(h):
			h.queue_free()
	_active_hazards.clear()

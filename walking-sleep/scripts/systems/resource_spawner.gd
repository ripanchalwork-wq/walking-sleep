class_name ResourceSpawner
extends Node2D
## Spawns collectible resources around the town during daytime

@export var spawn_radius: float = 500.0
@export var spawn_interval: float = 8.0
@export var max_resources: int = 10

var _active_resources: Array[Node] = []
var _spawn_timer: float = 0.0
var _day_active: bool = false

const RESOURCE_COLORS: Dictionary = {
	"wood": Color(0.55, 0.35, 0.15),
	"cloth": Color(0.8, 0.75, 0.9),
	"herbs": Color(0.2, 0.7, 0.3),
	"metal": Color(0.6, 0.6, 0.65),
}


func _ready() -> void:
	EventBus.day_started.connect(func() -> void: _day_active = true)
	EventBus.night_started.connect(_on_night_started)


func _process(delta: float) -> void:
	if not _day_active:
		return
	_spawn_timer -= delta
	if _spawn_timer <= 0.0:
		_spawn_resource()
		_spawn_timer = spawn_interval


func _spawn_resource() -> void:
	if _active_resources.size() >= max_resources:
		return

	var types: Array[String] = ["wood", "cloth", "herbs", "metal"]
	var type: String = types[randi() % types.size()]

	var angle: float = randf() * TAU
	var dist: float = randf_range(100.0, spawn_radius)
	var pos: Vector2 = global_position + Vector2(cos(angle), sin(angle)) * dist

	var resource := Area2D.new()
	resource.global_position = pos
	resource.add_to_group("resources")
	resource.set_meta("resource_type", type)

	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 12.0
	shape.shape = circle
	resource.add_child(shape)

	var visual := ColorRect.new()
	visual.size = Vector2(16, 16)
	visual.position = Vector2(-8, -8)
	visual.color = RESOURCE_COLORS.get(type, Color.WHITE)
	resource.add_child(visual)

	get_tree().current_scene.add_child(resource)
	_active_resources.append(resource)


func _on_night_started() -> void:
	_day_active = false
	for r: Node in _active_resources:
		if is_instance_valid(r):
			r.queue_free()
	_active_resources.clear()

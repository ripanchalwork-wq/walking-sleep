class_name NPCResident
extends CharacterBody2D
## Town NPC with daily schedule and corruption tracking

@export var npc_name: String = "Resident"
@export var npc_id: String = "npc_1"
@export var move_speed: float = 60.0

# Schedule locations
@export var home_position: Vector2 = Vector2.ZERO
@export var work_position: Vector2 = Vector2(200, 0)
@export var leisure_position: Vector2 = Vector2(-100, 150)

var target_position: Vector2 = Vector2.ZERO
var state: String = "idle"

# Corruption
var corruption_system: Node = null  # CorruptionSystem node


func _ready() -> void:
	add_to_group("npcs")
	add_to_group("residents")
	target_position = home_position

	corruption_system = get_node_or_null("CorruptionSystem")
	if corruption_system == null:
		var cs_script: GDScript = load("res://scripts/systems/corruption_system.gd")
		corruption_system = cs_script.new()
		corruption_system.name = "CorruptionSystem"
		add_child(corruption_system)

	RelationshipSystem.register_npc(npc_id)


func _physics_process(delta: float) -> void:
	if not visible:
		return
	_update_schedule()
	_move_to_target(delta)


func _update_schedule() -> void:
	var time: float = GameManager.game_time

	if time >= 6.0 and time < 10.0:
		target_position = home_position
	elif time >= 10.0 and time < 17.0:
		target_position = work_position
	elif time >= 17.0 and time < 20.0:
		target_position = leisure_position
	else:
		target_position = home_position


func _move_to_target(delta: float) -> void:
	var direction: Vector2 = target_position - global_position
	if direction.length() > 5.0:
		velocity = direction.normalized() * move_speed
		state = "walking"
		var sprite: Node = get_node_or_null("AnimatedSprite2D")
		if sprite and direction.x != 0.0:
			sprite.flip_h = direction.x < 0.0
	else:
		velocity = Vector2.ZERO
		state = "idle"
	move_and_slide()


func get_corruption_level() -> int:
	if corruption_system:
		return corruption_system.get_corruption_level()
	return 0


func on_rescue_success() -> void:
	if corruption_system:
		corruption_system.on_rescue_success()
	RelationshipSystem.change_npc_relation(npc_id, 10)
	EventBus.resident_rescued.emit(self)


func on_rescue_failed() -> void:
	if corruption_system:
		corruption_system.on_rescue_failed()
	RelationshipSystem.change_npc_relation(npc_id, -5)

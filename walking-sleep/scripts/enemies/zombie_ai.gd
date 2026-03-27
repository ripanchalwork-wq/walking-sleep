class_name ZombieAI
extends CharacterBody2D
## Zombie NPC with wander/chase/attack state machine

@export var walk_speed: float = 35.0
@export var chase_speed: float = 70.0
@export var detection_range: float = 160.0
@export var attack_range: float = 22.0
@export var damage_per_second: float = 8.0

var target: Node2D = null
var state: String = "idle"
var _owner_npc: Node = null

var _wander_dir: Vector2 = Vector2.ZERO
var _wander_time: float = 0.0
var _stun_timer: float = 0.0


func _ready() -> void:
	add_to_group("zombies")
	_choose_wander()


func _physics_process(delta: float) -> void:
	if _stun_timer > 0.0:
		_stun_timer -= delta
		velocity = Vector2.ZERO
		if _stun_timer <= 0.0:
			state = "idle"
		return

	match state:
		"idle":
			_process_idle(delta)
			_scan_for_targets()
		"chase":
			_process_chase(delta)
		"attack":
			_process_attack(delta)


func _process_idle(delta: float) -> void:
	_wander_time -= delta
	if _wander_time <= 0.0:
		_choose_wander()
	velocity = _wander_dir * walk_speed
	move_and_slide()


func _choose_wander() -> void:
	_wander_dir = Vector2(randf_range(-1.0, 1.0), randf_range(-1.0, 1.0)).normalized()
	_wander_time = randf_range(1.0, 3.0)


func _scan_for_targets() -> void:
	var pets: Array[Node] = get_tree().get_nodes_in_group("pets") as Array[Node]
	for p: Node in pets:
		var dist: float = global_position.distance_to(p.global_position)
		if dist <= detection_range:
			target = p as Node2D
			state = "chase"
			return


func _process_chase(delta: float) -> void:
	if target == null or not is_instance_valid(target):
		state = "idle"
		target = null
		return

	var dist: float = global_position.distance_to(target.global_position)
	if dist > detection_range * 1.4:
		target = null
		state = "idle"
		return
	if dist <= attack_range:
		state = "attack"
		return

	var dir: Vector2 = global_position.direction_to(target.global_position)
	velocity = dir * chase_speed
	move_and_slide()

	# Flip sprite
	var sprite: Node = get_node_or_null("AnimatedSprite2D")
	if sprite and dir.x != 0.0:
		sprite.flip_h = dir.x < 0.0


func _process_attack(delta: float) -> void:
	if target == null or not is_instance_valid(target):
		state = "idle"
		return

	var dist: float = global_position.distance_to(target.global_position)
	if dist > attack_range * 1.5:
		state = "chase"
		return

	velocity = Vector2.ZERO
	if target.has_method("damage"):
		target.damage(damage_per_second * delta)


func stun(duration: float) -> void:
	state = "stunned"
	_stun_timer = duration
	velocity = Vector2.ZERO


func set_chase_target(new_target: Node2D) -> void:
	target = new_target
	state = "chase"


func set_owner_reference(npc: Node) -> void:
	_owner_npc = npc


func get_owner_reference() -> Node:
	return _owner_npc


func apply_buff(multiplier: float) -> void:
	chase_speed *= multiplier
	damage_per_second *= multiplier

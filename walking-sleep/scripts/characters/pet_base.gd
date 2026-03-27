class_name PetBase
extends CharacterBody2D
## Base pet controller with movement, abilities, and state management

# Movement
@export var move_speed: float = 120.0
@export var acceleration: float = 8.0
@export var friction: float = 10.0

# State
enum PetState { IDLE, MOVE, STUNNED, EXHAUSTED }
var current_state: PetState = PetState.IDLE

# Components
var stats: Node = null  # PetStats node
var _ability_cooldowns: Dictionary = {}
var input_vector: Vector2 = Vector2.ZERO

# Pet identity
@export var pet_type: StringName = &"dog"
@export var pet_name: String = "Buddy"


func _ready() -> void:
	add_to_group("pets")
	stats = get_node_or_null("PetStats")
	if stats == null:
		var pet_stats_script: GDScript = load("res://scripts/characters/pet_stats.gd")
		stats = pet_stats_script.new()
		stats.name = "PetStats"
		add_child(stats)


func _physics_process(delta: float) -> void:
	_process_input()
	_process_state(delta)
	_process_movement(delta)


func _process(delta: float) -> void:
	_update_cooldowns(delta)


func _process_input() -> void:
	input_vector = Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")


func _process_state(_delta: float) -> void:
	match current_state:
		PetState.IDLE:
			if input_vector.length() > 0.1:
				current_state = PetState.MOVE
		PetState.MOVE:
			if input_vector.length() < 0.1:
				current_state = PetState.IDLE
		PetState.STUNNED:
			velocity = Vector2.ZERO
		PetState.EXHAUSTED:
			velocity *= 0.4


func _process_movement(delta: float) -> void:
	if current_state == PetState.MOVE:
		velocity = velocity.lerp(input_vector * move_speed, acceleration * delta)
	else:
		velocity = velocity.lerp(Vector2.ZERO, friction * delta)
	move_and_slide()

	# Flip sprite based on direction
	var sprite: Node = get_node_or_null("AnimatedSprite2D")
	if sprite and input_vector.x != 0.0:
		sprite.flip_h = input_vector.x < 0.0


# Ability system
func use_ability(ability_name: StringName) -> void:
	if _ability_cooldowns.has(ability_name) and _ability_cooldowns[ability_name] > 0.0:
		return
	if stats and stats.stamina < 10.0:
		return
	_activate_ability(ability_name)
	_ability_cooldowns[ability_name] = 3.0
	if stats:
		stats.stamina -= 10.0
	EventBus.pet_ability_used.emit(self, ability_name)


func _activate_ability(ability_name: StringName) -> void:
	for child: Node in get_children():
		if child.has_method("activate") and child.name.to_lower() == ability_name:
			child.activate()
			return

	match ability_name:
		&"bark_stun":
			_bark_stun()
		&"speed_dash":
			velocity *= 2.5
		&"safe_zone":
			pass


func _bark_stun() -> void:
	var stun_radius: float = 120.0
	for z: Node in get_tree().get_nodes_in_group("zombies"):
		var dist: float = global_position.distance_to(z.global_position)
		if dist <= stun_radius and z.has_method("stun"):
			z.stun(2.5)


func _update_cooldowns(delta: float) -> void:
	var to_remove: Array[StringName] = []
	for key: StringName in _ability_cooldowns:
		_ability_cooldowns[key] -= delta
		if _ability_cooldowns[key] <= 0.0:
			to_remove.append(key)
	for key: StringName in to_remove:
		_ability_cooldowns.erase(key)


# Damage
func damage(amount: float) -> void:
	if stats:
		stats.damage(amount)
		EventBus.pet_damaged.emit(self, amount)
		if stats.health <= 0:
			current_state = PetState.STUNNED
			EventBus.pet_exhausted.emit(self)


func heal(amount: float) -> void:
	if stats:
		stats.heal(amount)


func set_state(new_state: String) -> void:
	match new_state:
		"stunned": current_state = PetState.STUNNED
		"exhausted": current_state = PetState.EXHAUSTED
		"idle": current_state = PetState.IDLE
		"move": current_state = PetState.MOVE


func stun(duration: float) -> void:
	current_state = PetState.STUNNED
	await get_tree().create_timer(duration).timeout
	if current_state == PetState.STUNNED:
		current_state = PetState.IDLE

class_name AbilityBarkStun
extends Node2D
## Dog ability - stun nearby zombies with a bark shockwave

@export var stun_radius: float = 120.0
@export var stun_duration: float = 2.5
@export var cooldown: float = 5.0

var _cooldown_timer: float = 0.0


func _process(delta: float) -> void:
	if _cooldown_timer > 0.0:
		_cooldown_timer -= delta


func activate() -> void:
	if _cooldown_timer > 0.0:
		return
	_cooldown_timer = cooldown

	var zombies: Array[Node] = get_tree().get_nodes_in_group("zombies") as Array[Node]
	for z: Node in zombies:
		var dist: float = global_position.distance_to(z.global_position)
		if dist <= stun_radius and z.has_method("stun"):
			z.stun(stun_duration)

	EventBus.pet_ability_used.emit(get_parent(), &"bark_stun")


func is_ready() -> bool:
	return _cooldown_timer <= 0.0

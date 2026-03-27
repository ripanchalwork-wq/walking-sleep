class_name PackCoordinator
extends Node
## Coordinates zombie pack behavior

@export var pack_radius: float = 220.0
@export var pack_speed_bonus: float = 1.25
@export var share_target_distance: float = 260.0

var zombie: CharacterBody2D = null
var current_pack: Array[Node] = []
var _base_chase_speed: float = 0.0


func _ready() -> void:
	zombie = get_parent() as CharacterBody2D
	if zombie:
		_base_chase_speed = zombie.chase_speed


func _process(delta: float) -> void:
	if zombie == null:
		return
	_update_pack()
	_share_targets()
	_apply_pack_bonus()


func _update_pack() -> void:
	current_pack.clear()
	var zombies: Array[Node] = get_tree().get_nodes_in_group("zombies") as Array[Node]
	for z: Node in zombies:
		if z == zombie:
			continue
		var dist: float = zombie.global_position.distance_to(z.global_position)
		if dist <= pack_radius:
			current_pack.append(z)


func _share_targets() -> void:
	if zombie.target == null:
		return
	for member: Node in current_pack:
		var dist: float = zombie.global_position.distance_to(member.global_position)
		if dist <= share_target_distance and member.has_method("set_chase_target"):
			member.set_chase_target(zombie.target)


func _apply_pack_bonus() -> void:
	if _base_chase_speed <= 0.0:
		return
	if current_pack.size() >= 2:
		zombie.chase_speed = _base_chase_speed * pack_speed_bonus
	else:
		zombie.chase_speed = _base_chase_speed

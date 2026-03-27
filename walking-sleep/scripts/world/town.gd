extends Node2D
## Town scene controller - wires all systems together on load

@onready var pet: CharacterBody2D = $Pet
@onready var night_manager: Node = $Systems/NightManager
@onready var hud: CanvasLayer = $HUD


func _ready() -> void:
	_register_npcs()
	_setup_hud()
	_connect_hud_buttons()
	GameManager.start_game(GameManager.difficulty)


func _register_npcs() -> void:
	for npc: Node in get_tree().get_nodes_in_group("npcs"):
		night_manager.register_npc(npc)


func _setup_hud() -> void:
	hud.track_pet(pet)


func _connect_hud_buttons() -> void:
	var care_buttons: Node = hud.get_node_or_null("MarginContainer/VBoxContainer/PetCarePanel/CareButtons")
	if care_buttons == null:
		return
	var feed_btn: Button = care_buttons.get_node_or_null("FeedButton") as Button
	var heal_btn: Button = care_buttons.get_node_or_null("HealButton") as Button
	var train_btn: Button = care_buttons.get_node_or_null("TrainButton") as Button
	if feed_btn:
		feed_btn.pressed.connect(hud._on_feed_pressed)
	if heal_btn:
		heal_btn.pressed.connect(hud._on_heal_pressed)
	if train_btn:
		train_btn.pressed.connect(hud._on_train_pressed)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"ability_1"):
		pet.use_ability(&"bark_stun")
	elif event.is_action_pressed(&"ability_2"):
		pet.use_ability(&"shield_zone")
	elif event.is_action_pressed(&"interact"):
		_try_interact()


func _try_interact() -> void:
	var interact_range: float = 80.0
	# Check for nearby NPCs to interact with
	for npc: Node in get_tree().get_nodes_in_group("npcs"):
		if not npc.visible:
			continue
		var dist: float = pet.global_position.distance_to(npc.global_position)
		if dist <= interact_range:
			EventBus.show_notification.emit("Talking to %s" % npc.npc_name)
			return

	# Check for nearby resources
	for resource: Node in get_tree().get_nodes_in_group("resources"):
		var dist: float = pet.global_position.distance_to(resource.global_position)
		if dist <= interact_range:
			_collect_resource(resource)
			return


func _collect_resource(resource: Node) -> void:
	var type: String = resource.get_meta("resource_type", "wood") as String
	var amount: int = randi_range(1, 3)
	CraftingManager.add_resource(type, amount)
	EventBus.show_notification.emit("+%d %s" % [amount, type])
	resource.queue_free()

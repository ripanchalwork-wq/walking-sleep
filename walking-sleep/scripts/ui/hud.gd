extends CanvasLayer
## Stylized in-game HUD - all UI built in code for precise control

# Tracked pet reference
var _tracked_pet: Node = null
var _notification_timer: float = 0.0

# UI References (created in _ready)
var health_bar: ProgressBar
var hunger_bar: ProgressBar
var stamina_bar: ProgressBar
var loyalty_bar: ProgressBar
var fear_bar: ProgressBar
var panic_bar: ProgressBar
var humanity_bar: ProgressBar
var night_timer_label: Label
var day_label: Label
var notification_label: Label
var resource_label: Label
var pet_care_panel: Control
var portrait: TextureRect

# Colors
const BG_COLOR := Color(0.08, 0.06, 0.1, 0.75)
const TEXT_COLOR := Color(0.95, 0.88, 0.7)
const HEALTH_COLOR := Color(0.85, 0.2, 0.2)
const HUNGER_COLOR := Color(0.3, 0.55, 0.85)
const STAMINA_COLOR := Color(0.9, 0.75, 0.2)
const LOYALTY_COLOR := Color(0.3, 0.75, 0.4)
const FEAR_COLOR := Color(0.6, 0.3, 0.75)
const PANIC_COLOR := Color(0.9, 0.15, 0.1)
const HUMANITY_COLOR := Color(0.35, 0.8, 0.45)
const BAR_BG_COLOR := Color(0.15, 0.12, 0.18, 0.8)


func _ready() -> void:
	_build_top_left()
	_build_top_right()
	_build_top_center()
	_build_bottom_right()
	_build_bottom_center()
	_build_bottom_left()

	EventBus.update_night_timer.connect(_on_night_timer_update)
	EventBus.show_notification.connect(_on_notification)
	EventBus.day_started.connect(_on_day_started)
	EventBus.night_started.connect(_on_night_started)
	EventBus.town_humanity_changed.connect(_on_humanity_changed)
	EventBus.panic_level_changed.connect(_on_panic_changed)


func _process(delta: float) -> void:
	_update_pet_stats()
	_update_resources()
	if _notification_timer > 0.0:
		_notification_timer -= delta
		notification_label.modulate.a = clampf(_notification_timer / 0.5, 0.0, 1.0) if _notification_timer < 0.5 else 1.0
		if _notification_timer <= 0.0:
			notification_label.visible = false


func track_pet(pet: Node) -> void:
	_tracked_pet = pet


# ==================== BUILD UI ====================

func _build_top_left() -> void:
	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_TOP_LEFT)
	margin.add_theme_constant_override("margin_left", 12)
	margin.add_theme_constant_override("margin_top", 12)
	add_child(margin)

	var panel := PanelContainer.new()
	panel.add_theme_stylebox_override("panel", _make_panel_style(BG_COLOR, 8))
	margin.add_child(panel)

	var hbox := HBoxContainer.new()
	hbox.add_theme_constant_override("separation", 8)
	panel.add_child(hbox)

	# Pet portrait
	portrait = TextureRect.new()
	portrait.custom_minimum_size = Vector2(52, 52)
	portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	portrait.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
	var portrait_tex: Texture2D = load("res://assets/sprites/ui/p1.png")
	if portrait_tex:
		portrait.texture = portrait_tex
	hbox.add_child(portrait)

	# Stat bars column
	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 3)
	hbox.add_child(vbox)

	# Health icon + bar row
	health_bar = _make_stat_bar(vbox, "HP", HEALTH_COLOR, Vector2(130, 10))
	hunger_bar = _make_stat_bar(vbox, "HNG", HUNGER_COLOR, Vector2(130, 10))
	stamina_bar = _make_stat_bar(vbox, "STA", STAMINA_COLOR, Vector2(130, 10))

	# Loyalty + Fear row
	var small_row := HBoxContainer.new()
	small_row.add_theme_constant_override("separation", 4)
	vbox.add_child(small_row)
	loyalty_bar = _make_stat_bar(small_row, "LOY", LOYALTY_COLOR, Vector2(62, 7))
	fear_bar = _make_stat_bar(small_row, "FEAR", FEAR_COLOR, Vector2(62, 7))


func _build_top_right() -> void:
	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	margin.add_theme_constant_override("margin_right", 12)
	margin.add_theme_constant_override("margin_top", 12)
	margin.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	add_child(margin)

	var panel := PanelContainer.new()
	panel.add_theme_stylebox_override("panel", _make_panel_style(BG_COLOR, 8))
	margin.add_child(panel)

	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 4)
	panel.add_child(vbox)

	day_label = Label.new()
	day_label.text = "Day 1"
	day_label.add_theme_color_override("font_color", TEXT_COLOR)
	day_label.add_theme_font_size_override("font_size", 18)
	day_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	day_label.unique_name_in_owner = true
	day_label.name = "DayLabel"
	vbox.add_child(day_label)

	night_timer_label = Label.new()
	night_timer_label.text = ""
	night_timer_label.add_theme_color_override("font_color", Color(1.0, 0.85, 0.4))
	night_timer_label.add_theme_font_size_override("font_size", 24)
	night_timer_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	night_timer_label.visible = false
	night_timer_label.unique_name_in_owner = true
	night_timer_label.name = "NightTimerLabel"
	vbox.add_child(night_timer_label)

	# Humanity label + bar
	var h_label := Label.new()
	h_label.text = "Town Humanity"
	h_label.add_theme_color_override("font_color", Color(TEXT_COLOR, 0.7))
	h_label.add_theme_font_size_override("font_size", 11)
	h_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	vbox.add_child(h_label)

	humanity_bar = _make_bar(HUMANITY_COLOR, Vector2(140, 8))
	humanity_bar.max_value = 100.0
	humanity_bar.value = 80.0
	humanity_bar.unique_name_in_owner = true
	humanity_bar.name = "HumanityBar"
	vbox.add_child(humanity_bar)

	resource_label = Label.new()
	resource_label.text = ""
	resource_label.add_theme_color_override("font_color", Color(TEXT_COLOR, 0.8))
	resource_label.add_theme_font_size_override("font_size", 11)
	resource_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	resource_label.unique_name_in_owner = true
	resource_label.name = "ResourceLabel"
	vbox.add_child(resource_label)


func _build_top_center() -> void:
	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_CENTER_TOP)
	margin.add_theme_constant_override("margin_top", 12)
	margin.grow_horizontal = Control.GROW_DIRECTION_BOTH
	add_child(margin)

	panic_bar = _make_bar(PANIC_COLOR, Vector2(220, 6))
	panic_bar.max_value = 100.0
	panic_bar.value = 0.0
	panic_bar.visible = false
	panic_bar.unique_name_in_owner = true
	panic_bar.name = "PanicBar"
	margin.add_child(panic_bar)


func _build_bottom_right() -> void:
	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	margin.add_theme_constant_override("margin_right", 12)
	margin.add_theme_constant_override("margin_bottom", 12)
	margin.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	margin.grow_vertical = Control.GROW_DIRECTION_BEGIN
	add_child(margin)

	pet_care_panel = HBoxContainer.new()
	pet_care_panel.add_theme_constant_override("separation", 8)
	pet_care_panel.unique_name_in_owner = true
	pet_care_panel.name = "PetCarePanel"
	margin.add_child(pet_care_panel)

	_make_action_button(pet_care_panel, "res://assets/sprites/items/pet_food.png", "Feed", _on_feed_pressed)
	_make_action_button(pet_care_panel, "res://assets/sprites/items/medical_kit.png", "Heal", _on_heal_pressed)
	_make_action_button(pet_care_panel, "res://assets/sprites/items/pet_toy.png", "Train", _on_train_pressed)


func _build_bottom_center() -> void:
	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	margin.add_theme_constant_override("margin_bottom", 50)
	margin.grow_horizontal = Control.GROW_DIRECTION_BOTH
	margin.grow_vertical = Control.GROW_DIRECTION_BEGIN
	add_child(margin)

	notification_label = Label.new()
	notification_label.text = ""
	notification_label.add_theme_color_override("font_color", TEXT_COLOR)
	notification_label.add_theme_font_size_override("font_size", 16)
	notification_label.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.8))
	notification_label.add_theme_constant_override("shadow_offset_x", 2)
	notification_label.add_theme_constant_override("shadow_offset_y", 2)
	notification_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	notification_label.visible = false
	notification_label.unique_name_in_owner = true
	notification_label.name = "NotificationLabel"
	margin.add_child(notification_label)


func _build_bottom_left() -> void:
	# Minimal resource icons area
	pass


# ==================== HELPERS ====================

func _make_panel_style(color: Color, radius: int) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = color
	style.corner_radius_top_left = radius
	style.corner_radius_top_right = radius
	style.corner_radius_bottom_left = radius
	style.corner_radius_bottom_right = radius
	style.content_margin_left = 8.0
	style.content_margin_right = 8.0
	style.content_margin_top = 6.0
	style.content_margin_bottom = 6.0
	style.border_width_left = 1
	style.border_width_right = 1
	style.border_width_top = 1
	style.border_width_bottom = 1
	style.border_color = Color(0.4, 0.35, 0.25, 0.5)
	return style


func _make_bar(fill_color: Color, size: Vector2) -> ProgressBar:
	var bar := ProgressBar.new()
	bar.custom_minimum_size = size
	bar.max_value = 100.0
	bar.value = 100.0
	bar.show_percentage = false

	var bg := StyleBoxFlat.new()
	bg.bg_color = BAR_BG_COLOR
	bg.corner_radius_top_left = 3
	bg.corner_radius_top_right = 3
	bg.corner_radius_bottom_left = 3
	bg.corner_radius_bottom_right = 3
	bar.add_theme_stylebox_override("background", bg)

	var fg := StyleBoxFlat.new()
	fg.bg_color = fill_color
	fg.corner_radius_top_left = 3
	fg.corner_radius_top_right = 3
	fg.corner_radius_bottom_left = 3
	fg.corner_radius_bottom_right = 3
	bar.add_theme_stylebox_override("fill", fg)

	return bar


func _make_stat_bar(parent: Control, label_text: String, color: Color, size: Vector2) -> ProgressBar:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 4)
	parent.add_child(row)

	var lbl := Label.new()
	lbl.text = label_text
	lbl.add_theme_color_override("font_color", Color(color, 0.9))
	lbl.add_theme_font_size_override("font_size", 9)
	lbl.custom_minimum_size = Vector2(28, 0)
	row.add_child(lbl)

	var bar := _make_bar(color, size)
	row.add_child(bar)
	return bar


func _make_action_button(parent: Control, icon_path: String, tooltip: String, callback: Callable) -> void:
	var container := VBoxContainer.new()
	container.add_theme_constant_override("separation", 2)
	parent.add_child(container)

	var btn := TextureButton.new()
	btn.custom_minimum_size = Vector2(56, 56)
	btn.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
	btn.ignore_texture_size = true
	var tex: Texture2D = load(icon_path)
	if tex:
		btn.texture_normal = tex
	btn.pressed.connect(callback)
	btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	container.add_child(btn)

	var lbl := Label.new()
	lbl.text = tooltip
	lbl.add_theme_color_override("font_color", TEXT_COLOR)
	lbl.add_theme_font_size_override("font_size", 10)
	lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	container.add_child(lbl)


# ==================== UPDATE FUNCTIONS ====================

func _update_pet_stats() -> void:
	if _tracked_pet == null:
		return
	var stats: Node = _tracked_pet.get_node_or_null("PetStats")
	if stats == null:
		return
	health_bar.value = stats.health
	health_bar.max_value = stats.max_health
	hunger_bar.value = stats.hunger
	hunger_bar.max_value = stats.max_hunger
	stamina_bar.value = stats.stamina
	stamina_bar.max_value = stats.max_stamina
	loyalty_bar.value = stats.loyalty
	loyalty_bar.max_value = stats.max_loyalty
	fear_bar.value = stats.fear
	fear_bar.max_value = stats.max_fear


func _update_resources() -> void:
	resource_label.text = "W:%d  C:%d  H:%d  M:%d" % [
		CraftingManager.wood, CraftingManager.cloth,
		CraftingManager.herbs, CraftingManager.metal
	]


func _on_night_timer_update(time_remaining: float) -> void:
	night_timer_label.visible = true
	var minutes: int = int(time_remaining) / 60
	var seconds: int = int(time_remaining) % 60
	night_timer_label.text = "%d:%02d" % [minutes, seconds]


func _on_notification(text: String) -> void:
	notification_label.text = text
	notification_label.visible = true
	notification_label.modulate.a = 1.0
	_notification_timer = 3.0


func _on_day_started() -> void:
	night_timer_label.visible = false
	panic_bar.visible = false
	day_label.text = "Day %d" % GameManager.current_day
	pet_care_panel.visible = true


func _on_night_started() -> void:
	pet_care_panel.visible = false
	panic_bar.visible = true


func _on_humanity_changed(value: float) -> void:
	humanity_bar.value = value


func _on_panic_changed(level: int) -> void:
	panic_bar.value = level * 33.3


func _on_feed_pressed() -> void:
	if _tracked_pet and _tracked_pet.stats:
		_tracked_pet.stats.feed(25.0)
		EventBus.show_notification.emit("Fed your pet!")


func _on_heal_pressed() -> void:
	if _tracked_pet and _tracked_pet.stats:
		_tracked_pet.stats.heal(30.0)
		EventBus.show_notification.emit("Healed your pet!")


func _on_train_pressed() -> void:
	if _tracked_pet == null:
		return
	var training: Node = _tracked_pet.get_node_or_null("PetTraining")
	if training and _tracked_pet.stats:
		if training.start_training(_tracked_pet.stats):
			EventBus.show_notification.emit("Training started!")
		else:
			EventBus.show_notification.emit("Too tired to train!")

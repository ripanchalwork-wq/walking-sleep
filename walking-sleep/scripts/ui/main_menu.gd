extends Control
## Polished main menu with painted background and styled buttons

const BG_COLOR := Color(0.08, 0.06, 0.1, 0.75)
const TEXT_COLOR := Color(0.95, 0.88, 0.7)
const TITLE_COLOR := Color(1.0, 0.95, 0.8)
const BTN_NORMAL := Color(0.12, 0.1, 0.16, 0.85)
const BTN_HOVER := Color(0.2, 0.16, 0.25, 0.9)
const BTN_PRESSED := Color(0.08, 0.06, 0.1, 0.95)
const ACCENT_COLOR := Color(0.75, 0.6, 0.3)

var difficulty_panel: Control = null
var main_buttons: VBoxContainer = null


func _ready() -> void:
	_build_background()
	_build_overlay()
	_build_title()
	_build_main_buttons()
	_build_difficulty_panel()
	_build_version_label()


func _build_background() -> void:
	var bg := TextureRect.new()
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	bg.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	var tex: Texture2D = load("res://assets/sprites/day_scene.png")
	if tex:
		bg.texture = tex
	add_child(bg)


func _build_overlay() -> void:
	# Dark gradient overlay on the left side for text readability
	var overlay := ColorRect.new()
	overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	overlay.color = Color(0.0, 0.0, 0.0, 0.35)
	add_child(overlay)

	# Darker left panel area
	var left_panel := ColorRect.new()
	left_panel.anchor_right = 0.4
	left_panel.anchor_bottom = 1.0
	left_panel.offset_right = 0.0
	left_panel.color = Color(0.04, 0.03, 0.08, 0.6)
	add_child(left_panel)


func _build_title() -> void:
	var vbox := VBoxContainer.new()
	vbox.set_anchors_preset(Control.PRESET_CENTER_LEFT)
	vbox.grow_vertical = Control.GROW_DIRECTION_BOTH
	vbox.offset_left = 40.0
	vbox.offset_right = 400.0
	vbox.offset_top = -280.0
	vbox.offset_bottom = -180.0
	add_child(vbox)

	var title := Label.new()
	title.text = "Walking Sleep"
	title.add_theme_font_size_override("font_size", 48)
	title.add_theme_color_override("font_color", TITLE_COLOR)
	title.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.8))
	title.add_theme_constant_override("shadow_offset_x", 3)
	title.add_theme_constant_override("shadow_offset_y", 3)
	vbox.add_child(title)

	var subtitle := Label.new()
	subtitle.text = "When night falls, only your pet can save them."
	subtitle.add_theme_font_size_override("font_size", 14)
	subtitle.add_theme_color_override("font_color", Color(TEXT_COLOR, 0.7))
	subtitle.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.6))
	subtitle.add_theme_constant_override("shadow_offset_x", 1)
	subtitle.add_theme_constant_override("shadow_offset_y", 1)
	subtitle.autowrap_mode = TextServer.AUTOWRAP_WORD
	vbox.add_child(subtitle)


func _build_main_buttons() -> void:
	main_buttons = VBoxContainer.new()
	main_buttons.set_anchors_preset(Control.PRESET_CENTER_LEFT)
	main_buttons.grow_vertical = Control.GROW_DIRECTION_BOTH
	main_buttons.offset_left = 50.0
	main_buttons.offset_right = 300.0
	main_buttons.offset_top = -80.0
	main_buttons.offset_bottom = 120.0
	main_buttons.add_theme_constant_override("separation", 10)
	add_child(main_buttons)

	_make_menu_button(main_buttons, "New Game", _on_play_pressed)

	var continue_btn := _make_menu_button(main_buttons, "Continue", _on_continue_pressed)
	continue_btn.visible = SaveManager.save_exists()

	_make_menu_button(main_buttons, "Quit", _on_quit_pressed)


func _build_difficulty_panel() -> void:
	difficulty_panel = VBoxContainer.new()
	difficulty_panel.set_anchors_preset(Control.PRESET_CENTER_LEFT)
	difficulty_panel.grow_vertical = Control.GROW_DIRECTION_BOTH
	difficulty_panel.offset_left = 50.0
	difficulty_panel.offset_right = 350.0
	difficulty_panel.offset_top = -80.0
	difficulty_panel.offset_bottom = 160.0
	difficulty_panel.add_theme_constant_override("separation", 8)
	difficulty_panel.visible = false
	add_child(difficulty_panel)

	var choose_label := Label.new()
	choose_label.text = "Choose Difficulty"
	choose_label.add_theme_font_size_override("font_size", 22)
	choose_label.add_theme_color_override("font_color", ACCENT_COLOR)
	choose_label.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.6))
	choose_label.add_theme_constant_override("shadow_offset_x", 2)
	choose_label.add_theme_constant_override("shadow_offset_y", 2)
	difficulty_panel.add_child(choose_label)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	difficulty_panel.add_child(row)

	_make_difficulty_button(row, "res://assets/sprites/ui/easy_level.png", "Easy", 1)
	_make_difficulty_button(row, "res://assets/sprites/ui/normal_level.png", "Normal", 2)
	_make_difficulty_button(row, "res://assets/sprites/ui/hard_level.png", "Hard", 3)

	# Back button
	var spacer := Control.new()
	spacer.custom_minimum_size = Vector2(0, 10)
	difficulty_panel.add_child(spacer)

	var back_btn := _make_menu_button(difficulty_panel, "Back", _on_back_pressed)
	back_btn.custom_minimum_size = Vector2(100, 36)


func _build_version_label() -> void:
	var ver := Label.new()
	ver.text = "Walking Sleep v0.1 - Early Development"
	ver.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	ver.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	ver.grow_vertical = Control.GROW_DIRECTION_BEGIN
	ver.offset_left = -250.0
	ver.offset_top = -30.0
	ver.offset_right = -10.0
	ver.add_theme_font_size_override("font_size", 11)
	ver.add_theme_color_override("font_color", Color(1, 1, 1, 0.3))
	ver.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	add_child(ver)


# ==================== HELPERS ====================

func _make_menu_button(parent: Control, text: String, callback: Callable) -> Button:
	var btn := Button.new()
	btn.text = text
	btn.custom_minimum_size = Vector2(200, 48)
	btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

	# Normal style
	var normal := StyleBoxFlat.new()
	normal.bg_color = BTN_NORMAL
	normal.corner_radius_top_left = 6
	normal.corner_radius_top_right = 6
	normal.corner_radius_bottom_left = 6
	normal.corner_radius_bottom_right = 6
	normal.border_width_left = 1
	normal.border_width_right = 1
	normal.border_width_top = 1
	normal.border_width_bottom = 1
	normal.border_color = ACCENT_COLOR * Color(1, 1, 1, 0.4)
	btn.add_theme_stylebox_override("normal", normal)

	# Hover
	var hover := normal.duplicate()
	hover.bg_color = BTN_HOVER
	hover.border_color = ACCENT_COLOR * Color(1, 1, 1, 0.7)
	btn.add_theme_stylebox_override("hover", hover)

	# Pressed
	var pressed := normal.duplicate()
	pressed.bg_color = BTN_PRESSED
	btn.add_theme_stylebox_override("pressed", pressed)

	btn.add_theme_color_override("font_color", TEXT_COLOR)
	btn.add_theme_color_override("font_hover_color", Color(1, 0.95, 0.8))
	btn.add_theme_font_size_override("font_size", 18)

	btn.pressed.connect(callback)
	parent.add_child(btn)
	return btn


func _make_difficulty_button(parent: Control, icon_path: String, label_text: String, diff: int) -> void:
	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 4)
	parent.add_child(vbox)

	var btn := TextureButton.new()
	btn.custom_minimum_size = Vector2(72, 72)
	btn.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
	btn.ignore_texture_size = true
	var tex: Texture2D = load(icon_path)
	if tex:
		btn.texture_normal = tex
	btn.pressed.connect(_on_difficulty_selected.bind(diff))
	btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	vbox.add_child(btn)

	var lbl := Label.new()
	lbl.text = label_text
	lbl.add_theme_color_override("font_color", TEXT_COLOR)
	lbl.add_theme_font_size_override("font_size", 13)
	lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vbox.add_child(lbl)


# ==================== CALLBACKS ====================

func _on_play_pressed() -> void:
	main_buttons.visible = false
	difficulty_panel.visible = true


func _on_back_pressed() -> void:
	difficulty_panel.visible = false
	main_buttons.visible = true


func _on_difficulty_selected(diff: int) -> void:
	GameManager.difficulty = diff
	get_tree().change_scene_to_file("res://scenes/world/town.tscn")
	GameManager.start_game(diff)


func _on_continue_pressed() -> void:
	var data: Dictionary = SaveManager.load_game()
	if data.is_empty():
		return
	SaveManager.apply_save_data(data)
	get_tree().change_scene_to_file("res://scenes/world/town.tscn")
	GameManager.start_day()


func _on_quit_pressed() -> void:
	get_tree().quit()

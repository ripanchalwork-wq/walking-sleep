extends CanvasLayer
## Pause menu overlay

@onready var resume_button: Button = %ResumeButton
@onready var save_button: Button = %SaveButton
@onready var main_menu_button: Button = %MainMenuButton
@onready var panel: PanelContainer = %PausePanel

var _is_open: bool = false


func _ready() -> void:
	resume_button.pressed.connect(_on_resume)
	save_button.pressed.connect(_on_save)
	main_menu_button.pressed.connect(_on_main_menu)
	visible = false
	process_mode = Node.PROCESS_MODE_ALWAYS


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"pause"):
		toggle()
		get_viewport().set_input_as_handled()


func toggle() -> void:
	_is_open = !_is_open
	visible = _is_open
	GameManager.toggle_pause()


func _on_resume() -> void:
	toggle()


func _on_save() -> void:
	var data: Dictionary = SaveManager.create_save_data()
	SaveManager.save_game(data)
	EventBus.show_notification.emit("Game saved!")


func _on_main_menu() -> void:
	if _is_open:
		GameManager.toggle_pause()
	get_tree().change_scene_to_file("res://scenes/ui/main_menu.tscn")

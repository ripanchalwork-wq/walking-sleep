extends Node
## Manages overall game state and phase transitions

enum GamePhase { MAIN_MENU, DAY, NIGHT, PAUSED, GAME_OVER }

var current_phase: GamePhase = GamePhase.MAIN_MENU
var is_paused: bool = false

# Time tracking
var day_length: float = 120.0
var night_length: float = 90.0
var phase_timer: float = 0.0
var game_time: float = 8.0  # 24h clock, starts at 8 AM

# Difficulty
var difficulty: int = 1  # 1=easy, 2=normal, 3=hard
var current_day: int = 1

# References
var player_pet: Node = null
var active_npcs: Array[Node] = []
var active_zombies: Array[Node] = []


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS


func _process(delta: float) -> void:
	if is_paused or current_phase == GamePhase.MAIN_MENU:
		return

	phase_timer += delta
	_update_game_time(delta)

	match current_phase:
		GamePhase.DAY:
			if phase_timer >= day_length:
				start_night()
		GamePhase.NIGHT:
			var time_remaining: float = night_length - phase_timer
			EventBus.update_night_timer.emit(time_remaining)
			if phase_timer >= night_length:
				start_day()


func _update_game_time(delta: float) -> void:
	var hours_per_second: float = 24.0 / (day_length + night_length)
	game_time += hours_per_second * delta
	if game_time >= 24.0:
		game_time -= 24.0
	EventBus.time_updated.emit(game_time, current_phase == GamePhase.NIGHT)


func start_game(selected_difficulty: int = 1) -> void:
	difficulty = selected_difficulty
	current_day = 1
	start_day()


func start_day() -> void:
	current_phase = GamePhase.DAY
	phase_timer = 0.0
	game_time = 6.0
	EventBus.day_started.emit()
	EventBus.show_notification.emit("Day %d - Dawn arrives" % current_day)


func start_night() -> void:
	current_phase = GamePhase.NIGHT
	phase_timer = 0.0
	game_time = 20.0
	EventBus.night_started.emit()
	EventBus.show_notification.emit("Night falls... protect the town!")


func advance_day() -> void:
	current_day += 1


func toggle_pause() -> void:
	is_paused = !is_paused
	get_tree().paused = is_paused
	if is_paused:
		EventBus.game_paused.emit()
	else:
		EventBus.game_resumed.emit()


func get_night_time_remaining() -> float:
	if current_phase != GamePhase.NIGHT:
		return 0.0
	return max(0.0, night_length - phase_timer)


func trigger_game_over(reason: String) -> void:
	current_phase = GamePhase.GAME_OVER
	EventBus.game_over.emit(reason)

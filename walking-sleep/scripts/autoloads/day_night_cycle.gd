extends CanvasModulate
## Visual day/night cycle - apply as autoload or add to main scene

@export var day_color: Color = Color(1.0, 1.0, 1.0, 1.0)
@export var dusk_color: Color = Color(0.9, 0.65, 0.45, 1.0)
@export var night_color: Color = Color(0.15, 0.1, 0.25, 1.0)
@export var dawn_color: Color = Color(0.85, 0.75, 0.55, 1.0)

var _current_color: Color = Color.WHITE


func _ready() -> void:
	EventBus.time_updated.connect(_on_time_updated)
	color = day_color


func _on_time_updated(game_time: float, _is_night: bool) -> void:
	var target_color: Color

	if game_time >= 6.0 and game_time < 17.0:
		# Daytime
		target_color = day_color
	elif game_time >= 17.0 and game_time < 20.0:
		# Dusk transition
		var t: float = (game_time - 17.0) / 3.0
		target_color = day_color.lerp(dusk_color, t)
	elif game_time >= 20.0 or game_time < 4.0:
		# Night
		if game_time >= 20.0:
			var t: float = (game_time - 20.0) / 2.0
			target_color = dusk_color.lerp(night_color, clampf(t, 0.0, 1.0))
		else:
			target_color = night_color
	else:
		# Dawn transition (4 AM - 6 AM)
		var t: float = (game_time - 4.0) / 2.0
		target_color = night_color.lerp(dawn_color.lerp(day_color, t), t)

	color = color.lerp(target_color, 0.02)

extends Node
## Global event bus for cross-system communication

# Day/Night cycle
signal day_started
signal night_started
signal time_updated(current_time: float, is_night: bool)

# Pet signals
signal pet_stat_changed(pet: Node, stat: StringName, value: float)
signal pet_ability_used(pet: Node, ability: StringName)
signal pet_exhausted(pet: Node)
signal pet_damaged(pet: Node, amount: float)

# NPC/Resident signals
signal resident_rescued(resident: Node)
signal resident_transformed(resident: Node)
signal resident_corruption_changed(resident: Node, level: int)

# Town signals
signal town_infection_changed(new_level: float)
signal town_humanity_changed(new_value: float)
signal panic_level_changed(level: int)
signal max_panic_reached

# Combat signals
signal zombie_spawned(zombie: Node)
signal zombie_defeated(zombie: Node)
signal zombie_mutated(zombie: Node, stage: int)

# UI signals
signal show_notification(text: String)
signal update_night_timer(time_remaining: float)
signal objective_updated(objective: String)

# Game state
signal game_paused
signal game_resumed
signal game_over(reason: String)
signal ending_triggered(ending_name: String)

# Season events
signal season_event_started(event_name: String)
signal season_event_ended

# Crafting
signal item_crafted(item_name: String)
signal resource_collected(resource_type: String, amount: int)

# Escort
signal escort_started(npc: Node, pet: Node)
signal escort_completed(npc: Node)
signal escort_failed(npc: Node)

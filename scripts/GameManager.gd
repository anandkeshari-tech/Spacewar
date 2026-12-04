extends Node

var has_upgrade := false
var default_kills := 0
const KILLS_TO_UPGRADE := 3

func _ready() -> void:
	add_to_group("game_manager")

func on_enemy_killed(enemy_type: String) -> void:
	if enemy_type == "default" and not has_upgrade:
		default_kills += 1
		if default_kills >= KILLS_TO_UPGRADE:
			_upgrade()

func _upgrade() -> void:
	has_upgrade = true
	print("UPGRADE UNLOCKED! Switching player to strong laser.")
	
	# Find player using group or scene tree
	var player := get_tree().get_first_node_in_group("player")
	if player == null:
		# Fallback: search main scene if group was missed
		player = get_tree().current_scene.get_node_or_null("player")
	
	if player and player.has_method("apply_upgrade"):
		player.apply_upgrade()
	else:
		print("ERROR: GameManager could not find player to upgrade!")

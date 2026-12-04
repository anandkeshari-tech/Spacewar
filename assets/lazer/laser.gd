# res://laser/Laser.gd
extends Area2D

const SPEED: float = -600.0
var level: int = 1

func _ready() -> void:
	area_entered.connect(_on_area_entered)
	var spr: Sprite2D = _get_sprite()
	if spr:
		if level >= 2:
			spr.modulate = Color(0.4, 0.85, 1.0)   # Blue-cyan glow for upgraded laser
		else:
			spr.modulate = Color(1.0, 1.0, 1.0)   # Normal

func _get_sprite() -> Sprite2D:
	var found: Array[Node] = find_children("*", "Sprite2D", true, false)
	if found.size() > 0:
		return found[0] as Sprite2D
	return null

func _process(delta: float) -> void:
	global_position.y += SPEED * delta
	if global_position.y < -100:
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area.has_method("take_damage"):
		area.take_damage(level)
		queue_free()

extends Area2D

const SPEED := -600.0   # negative moves it upward on screen

func _process(delta: float) -> void:
	global_position.y += SPEED * delta

	# Remove laser when it leaves the top of the screen
	if global_position.y < -100:
		queue_free()

func _on_body_entered(body):
	queue_free()

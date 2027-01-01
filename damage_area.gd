extends Area2D

@export var damage: float = 1.0
@export var timer: Timer

func _on_body_entered(body: Node2D) -> void:
	if body is Entity and timer.is_stopped():
		body.take_damage(damage)
		timer.start()

func _on_timer_timeout() -> void:
	var has_target := false
	for body in get_overlapping_bodies():
		if body is Entity:
			body.take_damage(damage)
			has_target = true
	if not has_target:
		timer.stop()

extends Area2D

@export var interval := 0.5
var _cooldown := 0.0

@onready var player: Player = get_parent()

func _physics_process(delta: float) -> void:
	_cooldown -= delta
	if _cooldown > 0.0:
		return

	var total := 0.0
	for body in get_overlapping_bodies():
		if body is Enemy:
			total += body.contact_damage

	if total > 0.0:
		player.take_damage(total)
		_cooldown = interval

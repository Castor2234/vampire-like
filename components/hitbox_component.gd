extends Component


func _on_hitbox_area_entered(area: Area2D) -> void:
	component_owner.take_damage(10)

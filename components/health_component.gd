extends Component


@export var health_bar:ProgressBar
var health:float
var max_health:float

func _ready() -> void:
	max_health = component_owner.entity_stats.max_health
	health_bar.max_value = max_health
	health = max_health
	update()

func take_damage(value:float) -> void:
	health -= value
	if health <= 0:
		component_owner.kill()
	update()
	
func heal(value:float) -> void:
	health += value
	update()

func update() -> void:
	health = clamp(health, 0, max_health)
	health_bar.value = health
	

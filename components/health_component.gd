extends Component


@export var health_bar:ProgressBar
var health:float
var max_health:float

func init_component() -> void:
	max_health = component_owner.entity_stats.max_health
	health = max_health
	update()

func damage(value:float):
	health -= value
	if health <= 0:
		component_owner.kill()
	update()
	
func heal(value:float):
	health += value
	update()

func update():
	health = clamp(health, 0, max_health)
	health_bar.value = health
	

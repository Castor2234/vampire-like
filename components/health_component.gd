extends Component


@export var health_bar:ProgressBar
var health:int
var max_health:int

func _ready() -> void:
	max_health = component_owner.entity_stats.max_health
	health_bar.max_value = max_health
	health = max_health
	update()

func damage(value:int) -> void:
	health -= value
	if health <= 0:
		component_owner.kill()
	update()
	
func heal(value:int) -> void:
	health += value
	update()

func update() -> void:
	health = clamp(health, 0, max_health)
	health_bar.value = health
	

class_name Entity extends CharacterBody2D

@export var health_component:Component
@export var entity_stats:EntityStatsResource


func take_damage(value:float):
	health_component.take_damage(value)
	
func kill():
	queue_free()

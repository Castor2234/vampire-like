class_name Component extends Node


@onready var component_owner:Node = get_parent()

func _ready() -> void:
	init_component()
	
func init_component():
	pass

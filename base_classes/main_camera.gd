extends Camera2D

@export var following_node: Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if following_node:
		position = lerp(position, following_node.position, 10 * delta)

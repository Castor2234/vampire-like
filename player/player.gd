class_name Player extends Entity

const SPEED = 150.0
@export var animation_tree:AnimationTree

func _physics_process(delta: float) -> void:
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var velocity_vector = Vector2(input_dir.x, input_dir.y).normalized() * SPEED
	if input_dir:
		velocity = velocity_vector
		animation_tree.set("parameters/walk/blend_position", input_dir)
		#animation_tree.set("parameters/walk/blend_position", velocity_vector)
		
	else:
		velocity = Vector2.ZERO
	move_and_slide()

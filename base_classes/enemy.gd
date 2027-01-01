class_name Enemy extends Entity

@export var contact_damage := 10.0
@export var speed := 10.0
@export_flags_2d_physics var wall_mask := 1

var player: CharacterBody2D
var floor_layer: TileMapLayer

func _ready() -> void:
	# если в Entity есть _ready, добавь super()
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING  # важно для вида сверху
	player = get_tree().get_first_node_in_group("player") as Player
	floor_layer = get_tree().get_first_node_in_group("floor") as TileMapLayer

func _physics_process(_delta: float) -> void:
	if not is_instance_valid(player):
		return

	var radius := _spawn_radius()
	var limit := radius * 1.4  # больше радиуса спавна, чтобы не телепортировался по кругу
	if global_position.distance_squared_to(player.global_position) > limit * limit:
		_teleport(radius)
		return

	velocity = global_position.direction_to(player.global_position) * speed
	move_and_slide()

func _spawn_radius() -> float:
	var camera := get_viewport().get_camera_2d()
	var view_size := get_viewport_rect().size / camera.zoom
	return view_size.length() / 2.0 + 64.0  # сразу за углом экрана

func _has_floor(pos: Vector2) -> bool:
	var cell := floor_layer.local_to_map(floor_layer.to_local(pos))
	return floor_layer.get_cell_source_id(cell) != -1

func _teleport(radius: float) -> void:
	var query := PhysicsPointQueryParameters2D.new()
	query.collision_mask = wall_mask

	for i in 8:
		var angle := randf() * TAU
		# первые 4 попытки впереди игрока, остальные где угодно
		if i < 4 and player.velocity != Vector2.ZERO:
			angle = player.velocity.angle() + randf_range(-PI / 3, PI / 3)

		var pos := player.global_position + Vector2.from_angle(angle) * radius
		if not _has_floor(pos):
			continue

		query.position = pos
		if get_world_2d().direct_space_state.intersect_point(query, 1).is_empty():
			global_position = pos
			reset_physics_interpolation()
			return

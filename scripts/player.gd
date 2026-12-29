class_name Player
extends RigidBody3D

@export var move_force: float = 22.0
@export var max_speed: float = 14.0
@export var jump_impulse: float = 6.5
@export var respawn_position: Vector3 = Vector3(0.0, 2.0, 0.0)
@export var fall_threshold: float = -5.0

@onready var ground_ray: RayCast3D = $GroundRay

var input_enabled: bool = true
var _jump_cooldown: float = 0.0


func _ready() -> void:
	input_enabled = true
	reset_velocity()
	ground_ray.top_level = true
	ground_ray.add_exception(self)
	_sync_ground_ray()


func _physics_process(delta: float) -> void:
	if _jump_cooldown > 0.0:
		_jump_cooldown = maxf(_jump_cooldown - delta, 0.0)

	if global_position.y < fall_threshold:
		_respawn()
		return

	_sync_ground_ray()
	_apply_platform_carry()
	if not input_enabled:
		return

	_apply_movement()
	_handle_jump()


func reset_velocity() -> void:
	linear_velocity = Vector3.ZERO
	angular_velocity = Vector3.ZERO


func _apply_platform_carry() -> void:
	if not ground_ray.is_colliding():
		return
	var collider: Object = ground_ray.get_collider()
	if collider is MovingPlatform:
		var platform: MovingPlatform = collider as MovingPlatform
		apply_central_force(platform.current_acceleration * mass)


func _sync_ground_ray() -> void:
	ground_ray.global_position = global_position
	ground_ray.global_rotation = Vector3.ZERO
	ground_ray.force_raycast_update()


func _apply_movement() -> void:
	var input_vector: Vector2 = Input.get_vector(
		"move_left",
		"move_right",
		"move_forward",
		"move_back"
	)
	if input_vector == Vector2.ZERO:
		return

	var direction: Vector3 = _get_camera_relative_direction(input_vector)
	if direction != Vector3.ZERO:
		apply_central_force(direction * move_force)


func _get_camera_relative_direction(input_vector: Vector2) -> Vector3:
	var active_camera: Camera3D = get_viewport().get_camera_3d()
	if active_camera == null:
		return Vector3(input_vector.x, 0.0, input_vector.y)

	var camera_basis: Basis = active_camera.global_transform.basis
	var forward: Vector3 = -camera_basis.z
	forward.y = 0.0
	if forward.length_squared() > 0.0:
		forward = forward.normalized()

	var right: Vector3 = camera_basis.x
	right.y = 0.0
	if right.length_squared() > 0.0:
		right = right.normalized()

	return (right * input_vector.x) + (forward * -input_vector.y)


func _integrate_forces(state: PhysicsDirectBodyState3D) -> void:
	var horizontal_velocity: Vector2 = Vector2(state.linear_velocity.x, state.linear_velocity.z)
	if horizontal_velocity.length() > max_speed:
		var clamped_velocity: Vector2 = horizontal_velocity.normalized() * max_speed
		state.linear_velocity.x = clamped_velocity.x
		state.linear_velocity.z = clamped_velocity.y


func _handle_jump() -> void:
	if _jump_cooldown <= 0.0 and Input.is_action_just_pressed("jump") and ground_ray.is_colliding():
		apply_central_impulse(Vector3.UP * jump_impulse)
		_jump_cooldown = 0.15


func _respawn() -> void:
	global_position = respawn_position
	reset_velocity()

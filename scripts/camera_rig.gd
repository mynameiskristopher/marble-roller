extends Node3D

@export var target: Node3D
@export var offset: Vector3 = Vector3(0.0, 6.0, 9.0)
@export var follow_speed: float = 7.0
@export var look_offset: Vector3 = Vector3(0.0, 0.5, 0.0)
@export var orbit_sensitivity: float = 0.005
@export var yaw_key_speed: float = 2.0

@onready var camera: Camera3D = $Camera3D

var _yaw: float = 0.0


func _ready() -> void:
	if target != null:
		global_position = target.global_position
		_update_camera_transform()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		var motion_event: InputEventMouseMotion = event as InputEventMouseMotion
		_yaw -= motion_event.relative.x * orbit_sensitivity


func _physics_process(delta: float) -> void:
	if target == null:
		return

	_handle_yaw_keys(delta)
	var weight: float = clampf(follow_speed * delta, 0.0, 1.0)
	global_position = global_position.lerp(target.global_position, weight)
	_update_camera_transform()


func _handle_yaw_keys(delta: float) -> void:
	var yaw_input: float = 0.0
	if Input.is_physical_key_pressed(KEY_Q):
		yaw_input += 1.0
	if Input.is_physical_key_pressed(KEY_E):
		yaw_input -= 1.0
	if yaw_input != 0.0:
		_yaw += yaw_input * yaw_key_speed * delta


func _update_camera_transform() -> void:
	var rotated_offset: Vector3 = offset.rotated(Vector3.UP, _yaw)
	camera.position = rotated_offset
	var look_target: Vector3 = target.global_position + look_offset
	if not camera.global_position.is_equal_approx(look_target):
		camera.look_at(look_target, Vector3.UP)

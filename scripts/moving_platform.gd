class_name MovingPlatform
extends AnimatableBody3D

@export var point_a: Vector3 = Vector3(-1.6, 1.3, -6.5)
@export var point_b: Vector3 = Vector3(2.8, 1.3, -6.5)
@export var cycle_speed: float = 1.0

var current_velocity: Vector3 = Vector3.ZERO
var current_acceleration: Vector3 = Vector3.ZERO
var _phase: float = 0.0


func _ready() -> void:
	sync_to_physics = true
	global_position = point_a


func _physics_process(delta: float) -> void:
	_phase += delta * cycle_speed
	var span: Vector3 = point_b - point_a
	var t: float = 0.5 - 0.5 * cos(_phase)
	global_position = point_a + span * t
	current_velocity = span * (0.5 * cycle_speed * sin(_phase))
	current_acceleration = span * (0.5 * cycle_speed * cycle_speed * cos(_phase))

class_name Gem
extends Area3D

signal collected

@export var spin_speed: float = 2.5
@export var bob_amplitude: float = 0.12
@export var bob_speed: float = 3.0
@export var burst_count: int = 8
@export var burst_duration: float = 0.6

@onready var visual: Node3D = $Visual

var _elapsed_time: float = 0.0
var _is_collected: bool = false


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _process(delta: float) -> void:
	_elapsed_time += delta
	visual.rotate_y(spin_speed * delta)
	visual.position.y = sin(_elapsed_time * bob_speed) * bob_amplitude


func _on_body_entered(body: Node3D) -> void:
	if _is_collected or not body.is_in_group("player"):
		return
	_is_collected = true
	_spawn_pickup_pop()
	collected.emit()
	queue_free()


func _spawn_pickup_pop() -> void:
	var parent_node: Node = get_parent()
	if parent_node == null:
		return

	var particles: GPUParticles3D = GPUParticles3D.new()
	particles.amount = burst_count
	particles.lifetime = maxf(burst_duration - 0.1, 0.1)
	particles.one_shot = true
	particles.explosiveness = 1.0

	var process_mat: ParticleProcessMaterial = ParticleProcessMaterial.new()
	process_mat.direction = Vector3.UP
	process_mat.spread = 180.0
	process_mat.initial_velocity_min = 3.5
	process_mat.initial_velocity_max = 6.5
	process_mat.gravity = Vector3(0.0, -9.8, 0.0)
	process_mat.damping_min = 1.5
	process_mat.damping_max = 3.0
	process_mat.scale_min = 0.8
	process_mat.scale_max = 1.3
	particles.process_material = process_mat

	var cube_mat: StandardMaterial3D = StandardMaterial3D.new()
	cube_mat.albedo_color = Color(0.25, 1.0, 0.85, 1.0)
	cube_mat.emission_enabled = true
	cube_mat.emission = Color(0.2, 1.0, 0.8, 1.0)
	cube_mat.emission_energy_multiplier = 2.4

	var cube_mesh: BoxMesh = BoxMesh.new()
	cube_mesh.size = Vector3(0.14, 0.14, 0.14)
	cube_mesh.material = cube_mat
	particles.draw_pass_1 = cube_mesh

	parent_node.add_child(particles)
	particles.global_position = global_position
	particles.emitting = true

	var cleanup_timer: SceneTreeTimer = particles.get_tree().create_timer(burst_duration)
	cleanup_timer.timeout.connect(particles.queue_free)

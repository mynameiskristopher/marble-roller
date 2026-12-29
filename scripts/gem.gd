class_name Gem
extends Area3D

signal collected

@export var spin_speed: float = 2.5
@export var bob_amplitude: float = 0.12
@export var bob_speed: float = 3.0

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
	collected.emit()
	queue_free()

extends Area3D

@export var boost_impulse: float = 13.0


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node3D) -> void:
	if body is RigidBody3D and body.is_in_group("player"):
		var player_body: RigidBody3D = body as RigidBody3D
		player_body.linear_velocity.y = maxf(player_body.linear_velocity.y, 0.0)
		player_body.apply_central_impulse(Vector3.UP * boost_impulse)

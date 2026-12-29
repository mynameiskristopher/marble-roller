extends Node3D

@export var timer_duration: float = 90.0

@onready var player: RigidBody3D = $Player
@onready var hud: HUD = $HUD
@onready var gems_container: Node3D = $Gems

var gems_collected: int = 0
var total_gems: int = 0
var time_left: float = 90.0
var game_active: bool = true


func _ready() -> void:
	player.add_to_group("player")
	time_left = timer_duration
	gems_collected = 0
	total_gems = 0
	game_active = true

	for child: Node in gems_container.get_children():
		if child is Gem:
			var gem: Gem = child as Gem
			gem.collected.connect(_on_gem_collected)
			total_gems += 1

	hud.hide_result()
	hud.update_gems(gems_collected, total_gems)
	hud.update_time(time_left)


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()
		return

	if not game_active:
		return

	time_left = maxf(time_left - delta, 0.0)
	hud.update_time(time_left)

	if time_left <= 0.0:
		_end_game("Time's Up!")


func _on_gem_collected() -> void:
	if not game_active:
		return

	gems_collected += 1
	hud.update_gems(gems_collected, total_gems)

	if gems_collected >= total_gems:
		_end_game("You Win!")


func _end_game(message: String) -> void:
	game_active = false
	hud.show_result(message)

extends Node3D

const SAVE_PATH: String = "user://save.cfg"
const SAVE_SECTION: String = "records"
const SAVE_KEY: String = "best_time"

@export var timer_duration: float = 90.0

@onready var player: Player = $Player
@onready var hud: HUD = $HUD
@onready var gems_container: Node3D = $Gems

var gems_collected: int = 0
var total_gems: int = 0
var time_left: float = 90.0
var best_time: float = -1.0
var game_active: bool = true


func _ready() -> void:
	player.add_to_group("player")
	player.input_enabled = true
	player.reset_velocity()

	time_left = timer_duration
	gems_collected = 0
	total_gems = 0
	game_active = true
	_load_best_time()

	for child: Node in gems_container.get_children():
		if child is Gem:
			var gem: Gem = child as Gem
			gem.collected.connect(_on_gem_collected)
			total_gems += 1

	hud.hide_result()
	hud.update_gems(gems_collected, total_gems)
	hud.update_time(time_left)
	hud.update_best_time(best_time)


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("restart"):
		player.reset_velocity()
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
		var elapsed_time: float = maxf(timer_duration - time_left, 0.0)
		var message: String = "You Win!"
		if best_time < 0.0 or elapsed_time < best_time:
			best_time = elapsed_time
			_save_best_time(best_time)
			hud.update_best_time(best_time)
			message = "New Record! %.1fs" % best_time
		_end_game(message)


func _end_game(message: String) -> void:
	game_active = false
	player.input_enabled = false
	hud.show_result(message)


func _load_best_time() -> void:
	var config: ConfigFile = ConfigFile.new()
	if config.load(SAVE_PATH) == OK:
		best_time = float(config.get_value(SAVE_SECTION, SAVE_KEY, -1.0))
	else:
		best_time = -1.0


func _save_best_time(record_time: float) -> void:
	var config: ConfigFile = ConfigFile.new()
	config.set_value(SAVE_SECTION, SAVE_KEY, record_time)
	config.save(SAVE_PATH)

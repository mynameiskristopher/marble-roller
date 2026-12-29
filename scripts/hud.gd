class_name HUD
extends CanvasLayer

@onready var gems_label: Label = $GemsLabel
@onready var time_label: Label = $TimeLabel
@onready var best_label: Label = $BestLabel
@onready var result_overlay: PanelContainer = $ResultOverlay
@onready var result_label: Label = $ResultOverlay/MarginContainer/VBoxContainer/ResultLabel


func _ready() -> void:
	hide_result()


func update_gems(collected: int, total: int) -> void:
	gems_label.text = "Gems: %d / %d" % [collected, total]


func update_time(time_left: float) -> void:
	time_label.text = "Time: %.1f" % maxf(time_left, 0.0)


func update_best_time(best_time: float) -> void:
	if best_time < 0.0:
		best_label.text = "Best: --"
	else:
		best_label.text = "Best: %.1fs" % best_time


func show_result(message: String) -> void:
	result_label.text = message
	result_overlay.visible = true


func hide_result() -> void:
	result_overlay.visible = false

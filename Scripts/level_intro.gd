extends CanvasLayer

signal intro_finished

@export var level_text := "LEVEL 1"
@export var label_fade_in_time := 0.8
@export var label_visible_time := 1.2
@export var label_fade_out_time := 0.6
@export var screen_fade_out_time := 0.8

@onready var fade_rect: ColorRect = $ColorRect
@onready var level_label: Label = $ColorRect/Label


func _ready() -> void:
	level_label.text = level_text
	
	fade_rect.modulate.a = 1.0
	level_label.modulate.a = 0.0
	
	play_intro()


func play_intro() -> void:
	var tween := create_tween()
	
	tween.tween_property(level_label, "modulate:a", 1.0, label_fade_in_time)
	tween.tween_interval(label_visible_time)
	tween.tween_property(level_label, "modulate:a", 0.0, label_fade_out_time)
	tween.tween_property(fade_rect, "modulate:a", 0.0, screen_fade_out_time)
	
	await tween.finished
	
	visible = false
	intro_finished.emit()

extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		toggle_pause()

func toggle_pause():
	# Inverte lo stato della pausa (se è true diventa false, e viceversa)
	var new_pause_state = not get_tree().paused
	get_tree().paused = new_pause_state
	
	# Mostra o nasconde il menu in base alla pausa
	visible = new_pause_state

func _on_resume_button_pressed():
	# Se clicchi Riprendi, togliamo la pausa
	toggle_pause()

func _on_quit_to_menu_button_pressed():
	# IMPORTANTE: togliamo SEMPRE la pausa prima di cambiare scena, 
	# altrimenti il menu principale nascerà "congelato"!
	get_tree().paused = false 
	get_tree().change_scene_to_file("res://Scenes/menu.tscn")

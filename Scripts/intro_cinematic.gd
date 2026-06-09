extends Control

@export var slides : Array[Texture2D]

#gestione dei tempi 
@export var slide_duration: float =  4.0
@export var transition_duration: float  = 1.0


@export var next_scene_path : String = "res://Scenes/menu.tscn"
@onready var slide_show : TextureRect = $Slideshow

var current_slide_index : int = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	slide_show.modulate.a = 0.0
	
	if slides.size()>0:
		_play_next_slide()
	else:
		_finish_intro()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _play_next_slide():
	# Questo ciclo si ripete automaticamente per ogni immagine caricata
	for i in range(slides.size()):
		
		# Assicuriamoci che l'immagine parta completamente invisibile
		slide_show.modulate.a = 0.0
		
		# Imposta l'immagine attuale
		slide_show.texture = slides[i]
		
		# --- FADE IN MORBIDO ---
		var tween_in = create_tween()
		tween_in.tween_property(slide_show, "modulate:a", 1.0, transition_duration) \
			.set_trans(Tween.TRANS_SINE) \
			.set_ease(Tween.EASE_IN_OUT)
		await tween_in.finished
		
		# --- PAUSA ---
		await get_tree().create_timer(slide_duration).timeout
		
		# --- FADE OUT MORBIDO ---
		var tween_out = create_tween()
		tween_out.tween_property(slide_show, "modulate:a", 0.0, transition_duration) \
			.set_trans(Tween.TRANS_SINE) \
			.set_ease(Tween.EASE_IN_OUT)
		await tween_out.finished

	# Quando il ciclo ha mostrato tutte le immagini e ha finito di girare, chiudi l'intro
	_finish_intro()
	
func _input(event):
	# 1. Controlla i tasti della tastiera (Invio, Spazio, Esc)
	if event.is_action_pressed("ui_accept") or event.is_action_pressed("ui_cancel"):
		_finish_intro()
		
	# 2. Controlla il clic del mouse
	elif event is InputEventMouseButton:
		# Verifica che sia il Tasto Sinistro e che sia stato PREMUTO (non rilasciato)
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			_finish_intro()

func _finish_intro():
	get_tree().call_deferred("change_scene_to_file", next_scene_path)

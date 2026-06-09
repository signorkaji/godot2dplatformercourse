extends BaseLevel

@onready var level_intro = $LevelIntroCanvas


func _ready() -> void:
	super._ready()
	player.can_move = false
	
	level_intro.intro_finished.connect(_on_intro_finished)


func _on_intro_finished() -> void:
	player.can_move = true

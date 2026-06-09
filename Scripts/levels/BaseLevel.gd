extends Node2D




class_name BaseLevel

@export var bullet_scene: PackedScene
@export var level_title := "LEVEL 1"

@onready var player = $Player

@onready var bullets_container: Node2D = $Bullets

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("BASE LEVEL: ready partito")
	print("Player trovato: ", player)
	
	player.shoot.connect(_on_player_shoot)
	print("BASE LEVEL: signal collegato")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_player_shoot(spawn_position: Vector2, direction: Vector2) -> void:
	print("SHOOT ricevuto")
	print("spawn_position: ", spawn_position)
	print("direction: ", direction)
	if bullet_scene == null:
		push_warning("Bullet scene non assegnata")
		return
	var bullet = bullet_scene.instantiate()
	bullets_container.add_child(bullet)
	bullet.global_position = spawn_position
	bullet.direction = direction
	
	print("Bullet creata: ", bullet)
	print("Bullet global_position: ", bullet.global_position)

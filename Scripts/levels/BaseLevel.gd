extends Node2D




class_name BaseLevel

@export var bullet_scene: PackedScene
@export var level_title := "LEVEL 1"
var explosion_scene = preload("res://Scenes/explosion.tscn")

@onready var player = $Player

@onready var bullets_container: Node2D = $Bullets

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player.shoot.connect(_on_player_shoot)
	for drone in get_tree().get_nodes_in_group("Drones"):
		print(drone)
		drone.connect('explode', create_explosion)

func create_explosion(pos:Vector2):
	var explosion = explosion_scene.instantiate()
	explosion.setup(pos)
	call_deferred('_add_explosion', explosion)

func _add_explosion(explosion):
	bullets_container.add_child(explosion)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_player_shoot(spawn_position: Vector2, direction: Vector2) -> void:
	#print("SHOOT ricevuto")
	#print("spawn_position: ", spawn_position)
	#print("direction: ", direction)
	if bullet_scene == null:
		push_warning("Bullet scene non assegnata")
		return
	var bullet = bullet_scene.instantiate()
	bullets_container.add_child(bullet)
	bullet.global_position = spawn_position
	bullet.direction = direction
	
	#print("Bullet creata: ", bullet)
	#print("Bullet global_position: ", bullet.global_position)

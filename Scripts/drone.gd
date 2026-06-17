extends CharacterBody2D

var direction: Vector2
var speed: float = 50.0

var player: CharacterBody2D
var health: int = 3:
	set(value):
		health = value 
		if health <= 0:
			explode.emit(position)
			queue_free()


signal explode(pos: Vector2)


func _physics_process(delta: float) -> void:
	if player:
		var dir = (player.position -position).normalized()
		velocity = dir* speed
		move_and_slide()
		

	
func hit():
	print("colpito!")
	health-=1
	


func _on_player_detection_area_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		player = body


func _on_player_detection_area_body_exited(body: Node2D) -> void:
	player = null


func _on_collision_shape_2d_2_body_entered(body: Node2D) -> void:
	print("sto per esplodere")
	explode.emit(position)
	queue_free()
	

	

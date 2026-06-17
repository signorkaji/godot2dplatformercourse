extends CharacterBody2D

signal OnUpdateHealth (health : int)
signal OnUpdateScore (score : int)
signal shoot(pos: Vector2, dir: Vector2) 




@export var health : int = 3

var move_input : float

# direzione dello sparo 
var facing_direction := Vector2.RIGHT

@onready var sprite : Sprite2D = $Sprite
@onready var anim : AnimationPlayer = $AnimationPlayer
@onready var audio : AudioStreamPlayer = $AudioStreamPlayer
@onready var reload_timer : Timer = $Timer/ReloadTimer
@onready var shoot_point: Marker2D = $ShootPoint
@onready var cross_hair: Sprite2D = $Crosshair


var direction_x: float
var can_move := true

var take_damage_sfx : AudioStream = preload("res://Audio/take_damage.wav")
var coin_sfx : AudioStream = preload("res://Audio/coin.wav")


# variabili per la matematica del salto 
# player jumping script
@export_category("jump")
@export var jump_height: float = 100
@export var jump_time_to_peak: float = 0.5
@export var jump_time_to_descent: float = 0.4
@export var jump_force : float = 200
@onready var jump_velocity: float = ((2.0 * jump_height) / jump_time_to_peak) * -1.0
@onready var jump_gravity: float = ((-2.0 * jump_height) / (jump_time_to_peak * jump_time_to_peak)) * -1.0
@onready var fall_gravity: float = ((-2.0 * jump_height) / (jump_time_to_peak * jump_time_to_descent)) * -1.0
@export var gravity : float = 500

@export_category("move")
@export var move_speed : float = 120
@export var acceleration : float = 600.0
@export var braking : float = 800.0

@export_category("shooting")
@export var crosshair_distance: float = 50

func _physics_process(delta):
	if not can_move:
		velocity.x = 0
		move_and_slide()
		return
	# gravity
	if not is_on_floor():
		velocity.y += get_custom_gravity() * delta
	
	# get the move input
	move_input = Input.get_axis("move_left", "move_right")
	if move_input > 0:
		facing_direction = Vector2.RIGHT
	elif move_input < 0:
		facing_direction = Vector2.LEFT
	# movement
	#if move_input != 0:
	#	velocity.x = lerp(velocity.x, move_input * move_speed, acceleration * delta)
	#else:
	#	velocity.x = lerp(velocity.x, 0.0, braking * delta)
	if move_input != 0:
		velocity.x = move_toward(velocity.x, move_input*move_speed, acceleration*delta) 
	else:
		velocity.x = move_toward(velocity.x, 0, braking*delta)
	
	# jumping
	if Input.is_action_pressed("jump") and is_on_floor():
		#velocity.y = -jump_force
		velocity.y =  jump_velocity
		
	if Input.is_action_just_pressed("shoot") and not reload_timer.time_left:
		
		shoot.emit(shoot_point.global_position, facing_direction)
		reload_timer.start()
	
	move_and_slide()

func _process(_delta):
	if velocity.x != 0:
		sprite.flip_h = velocity.x > 0
	
	if global_position.y > 200:
		set_process(false) # Ottimo averlo messo qui! Blocca il loop.
		take_damage(1)
		
		# Se il giocatore è ancora vivo, ricarichiamo la scena.
		# Se è morto, take_damage ha GIÀ chiamato game_over, quindi non facciamo nulla.
		if PlayerStats.health > 0:
			get_tree().reload_current_scene()
	
	_manage_animation()
	cross_hair.update(get_local_mouse_position().normalized(), crosshair_distance)

func _manage_animation ():
	if not is_on_floor():
		anim.play("jump")
	elif move_input != 0:
		anim.play("move")
	else:
		anim.play("idle")

func take_damage (amount : int):
	print(PlayerStats.health)
	PlayerStats.health-=1
	OnUpdateHealth.emit(PlayerStats.health)
	_damage_flash()
	play_sound(take_damage_sfx)
	
	if PlayerStats.health <= 0:
		call_deferred("game_over")

func game_over ():
	get_tree().change_scene_to_file("res://Scenes/menu.tscn")

func increase_score (amount : int):
	PlayerStats.score += amount
	OnUpdateScore.emit(PlayerStats.score)
	play_sound(coin_sfx)

func _damage_flash ():
	sprite.modulate = Color.RED
	await get_tree().create_timer(0.05).timeout
	sprite.modulate = Color.WHITE

func play_sound (sound : AudioStream):
	audio.stream = sound
	audio.play()
	
func get_custom_gravity() -> float:
	if velocity.y < 0.0:
		return jump_gravity
	else:
		return fall_gravity

func hit():
	take_damage(1)

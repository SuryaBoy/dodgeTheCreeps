extends CharacterBody2D


const SPEED = 300.0

@onready var bullet_scene = preload("res://scenes/bullet.tscn")
@export var shoot_cooldown = 0.3
@export var max_health = 3
@export var game_over_scene : PackedScene
var shoot_timer = 0.0
var current_health
var score = 0
var is_tilting = false
@onready var explosion_player: AudioStreamPlayer2D = $ExplosionPlayer
@onready var sprite_2d: AnimatedSprite2D = $Sprite2D

signal health_update(health)
signal score_update(score)

func _ready():
	current_health = max_health

func _physics_process(delta: float) -> void:


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	var direction_y := Input.get_axis("ui_up", "ui_down")
	if direction:
		velocity.x = direction * SPEED
		if direction == -1:
			sprite_2d.flip_h = false
		elif direction == 1:
			sprite_2d.flip_h = true
		if !is_tilting:
			sprite_2d.play("tilt_animation")
			is_tilting = true
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		is_tilting = false
		sprite_2d.play("default")
		
	if direction_y:
		velocity.y = direction_y * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)

	move_and_slide()

func _process(delta: float) -> void:
	shoot_timer = shoot_timer - delta
	if Input.is_action_pressed("shoot_bullets") and shoot_timer <=0:
		shoot_bullet()
		shoot_timer = shoot_cooldown
		
		
func shoot_bullet() :
	var bullet = bullet_scene.instantiate()
	bullet.position = position - Vector2(0,20)
	get_tree().current_scene.add_child(bullet)
	bullet.play_shoot_sound()
	bullet.connect("add_score",add_score)


func _on_player_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemies") :
		if body.has_node("ExplosionAnimation"):
			explosion_player.play()
			body.get_node("Sprite2D").hide()
			body.get_node("ExplosionAnimation").show()
			body.get_node("ExplosionAnimation").play("explosion")
			body.get_node("ExplosionParticle").restart()
			body.get_node("CollisionShape2D").set_deferred("disabled",true)
			take_damage()
		elif body is EnemyShip:
			body.get_node("CollisionShape2D").set_deferred("disabled",true)
			body.start_explosion()
			take_damage()
			
func take_damage():
	current_health = current_health - 1
	emit_signal("health_update",current_health)
	if current_health <= 0:
		game_over()


func game_over():
	var game_over = game_over_scene.instantiate()
	get_tree().current_scene.add_child(game_over)
	queue_free()

func add_score(amount):
	score = score + amount
	emit_signal("score_update",score)

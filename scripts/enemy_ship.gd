extends CharacterBody2D

class_name EnemyShip

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var speed = 150
var player

func _ready():
	animated_sprite_2d.frame = randi_range(0,2)
	speed = randi_range(150,400)
	player = get_node("/root/Main/Player")

func _physics_process(delta: float) -> void:
	if player:
		var direction = (player.global_position - global_position).normalized()
		velocity = direction * speed
		move_and_slide()

func start_explosion():
	speed = 0
	animated_sprite_2d.play("explosion")
	GlobalAudioManager.play_sound(GlobalAudioManager.explosion_1)


func _on_animated_sprite_2d_animation_finished() -> void:
	queue_free()

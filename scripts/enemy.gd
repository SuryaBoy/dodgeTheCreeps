extends CharacterBody2D
@onready var explosion_animation: AnimatedSprite2D = $ExplosionAnimation
@onready var explosion_player: AudioStreamPlayer2D = $ExplosionPlayer


const SPEED = 100.0

func _ready():
	explosion_animation.hide()

func _physics_process(delta: float) -> void:
	velocity = Vector2(0,SPEED)
	move_and_slide()


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
	print("exited")


func _on_explosion_animation_animation_finished() -> void:
	pass


func _on_explosion_particle_finished() -> void:
	pass
	
func play_explosion_sound():
	explosion_player.play()


func _on_explosion_player_finished() -> void:
	queue_free()

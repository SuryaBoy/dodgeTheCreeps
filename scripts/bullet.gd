extends Area2D

@export var speed = 400
@onready var bullet_sound: AudioStreamPlayer2D = $BulletSound

signal add_score(amount)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y = position.y - speed * delta
	if position.y <= -10 :
		queue_free()




func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemies") :
		queue_free()
		if body.has_node("ExplosionAnimation"):
			emit_signal("add_score",10)
			body.play_explosion_sound()
			body.get_node("Sprite2D").hide()
			body.get_node("ExplosionAnimation").show()
			body.get_node("ExplosionAnimation").play("explosion")
			body.get_node("ExplosionParticle").restart()
			body.get_node("CollisionShape2D").set_deferred("disabled",true)
		elif body is EnemyShip:
			emit_signal("add_score",20)
			body.start_explosion()
			body.get_node("CollisionShape2D").set_deferred("disabled",true)
		

func play_shoot_sound():
	bullet_sound.play()

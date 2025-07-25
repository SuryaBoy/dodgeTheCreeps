extends Area2D

@export var speed = 400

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
		emit_signal("add_score",10)
		queue_free()
		if body.has_node("ExplosionAnimation"):
			body.get_node("Sprite2D").hide()
			body.get_node("ExplosionAnimation").show()
			body.get_node("ExplosionAnimation").play("explosion")
			body.get_node("ExplosionParticle").restart()
			body.get_node("CollisionShape2D").set_deferred("disabled",true)
		

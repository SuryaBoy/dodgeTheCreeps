extends Area2D

@export var speed = 400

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
		body.queue_free()
		queue_free()

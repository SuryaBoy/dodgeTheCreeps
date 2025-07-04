extends CharacterBody2D


const SPEED = 300.0

@onready var bullet_scene = preload("res://scenes/bullet.tscn")
@export var shoot_cooldown = 0.3
var shoot_timer = 0.0

func _physics_process(delta: float) -> void:


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	var direction_y := Input.get_axis("ui_up", "ui_down")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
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

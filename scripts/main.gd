extends Node

@onready var enemy_scene = preload("res://scenes/enemy.tscn")
@onready var enemy_spawn_timer: Timer = $EnemySpawnTimer
@onready var enemy_spawn_point: Marker2D = $EnemySpawnPoint

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_enemy_spawn_timer_timeout() -> void:
	var enemy = enemy_scene.instantiate()
	var screen_width = get_viewport().size.x
	enemy.global_position = Vector2(randf_range(0,screen_width),enemy_spawn_point.position.y)
	add_child(enemy)
	

extends Node

@onready var enemy_scene = preload("res://scenes/enemy.tscn")
@onready var enemy_spawn_timer: Timer = $EnemySpawnTimer
@onready var enemy_spawn_point: Marker2D = $EnemySpawnPoint
@onready var player: CharacterBody2D = $Player
@onready var health_label: Label = $UiControl/HealthLabel
@onready var score_label: Label = $UiControl/ScoreLabel
@onready var music_player: AudioStreamPlayer2D = $MusicPlayer
@onready var enemy_ship_scene = preload("res://scenes/enemy_ship.tscn")
@onready var random_spawn_timer: Timer = $RandomSpawnTimer

var max_enemy_spawn_timer = 5
var min_enemy_spawn_timer = 2

var screen_width
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player.connect("health_update",update_health_label)
	player.connect("score_update",update_score_label)
	screen_width = get_viewport().size.x
	start_spawn_timer()
	GlobalAudioManager.play_music(GlobalAudioManager.background_music)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_enemy_spawn_timer_timeout() -> void:
	var enemy = enemy_scene.instantiate()
	enemy.global_position = Vector2(randf_range(0,screen_width),enemy_spawn_point.position.y)
	add_child(enemy)
	
func update_health_label(health):
	health_label.text = "Health - " + str(health)
	
func update_score_label(score):
	score_label.text = "Score - %d"%score


func _on_music_player_finished() -> void:
	music_player.play()

func start_spawn_timer():
	var wait_time = randi_range(min_enemy_spawn_timer,max_enemy_spawn_timer)
	random_spawn_timer.start(wait_time)

func _on_random_spawn_timer_timeout() -> void:
	spawn_enemy_ship()
	start_spawn_timer()

func spawn_enemy_ship():
	var enemy_ship = enemy_ship_scene.instantiate()
	enemy_ship.global_position =  Vector2(randf_range(0,screen_width),enemy_spawn_point.position.y)
	add_child(enemy_ship)

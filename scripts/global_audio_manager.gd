extends Node

var players = {}
var music_player = null
var background_music = preload("res://assets/sound/music/LonePeakMusic - 24 Shards -Retro Gaming Version-.wav")
var shoot_sound  = preload("res://assets/sound/sfx/shoot.mp3")
var explosion_1 = preload("res://assets/sound/sfx/explosion1.mp3")
var explosion_2 = preload("res://assets/sound/sfx/explosion11.mp3")

@onready var current_music : AudioStream = null


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in 8:
		var player = AudioStreamPlayer.new()
		add_child(player)
		players[i] = player
	
	music_player = AudioStreamPlayer.new()
	music_player.connect("finished",loop_music)
	add_child(music_player)
		


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func play_sound(sound:AudioStream) :
	for player in players.values():
		if not player.playing :
			player.stream = sound
			player.play()
			return
			
	print("No availabel audio players - increase the pool")
	
func play_music(sound:AudioStream):
	if current_music != null and music_player.playing:
		music_player.stop()
	music_player.stream = sound
	music_player.play()
	current_music = sound

func loop_music() :
	if current_music:
		play_music(current_music)
		
func stop_music() :
	if music_player.playing:
		music_player.stop()
		music_player.stream = null
		current_music = null

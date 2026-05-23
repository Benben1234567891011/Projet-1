extends Node

var son_en_ecoute: bool = false
var bump = preload("res://Audio/bump.mp3")

var lecteur_bgm: AudioStreamPlayer = null
var musique_actuelle: AudioStream = null

func _ready() -> void:
	lecteur_bgm = AudioStreamPlayer.new()
	add_child(lecteur_bgm)
	lecteur_bgm.bus = "Music"

func play_sfx(stream: AudioStream):
	if stream == null:
		arreter_bgm()
		return
	
	son_en_ecoute = true
	var player = AudioStreamPlayer.new()
	add_child(player)
	player.stream = stream
	player.bus = "SFX"
	
	player.play()
	
	player.finished.connect(func():
		player.queue_free()
		get_tree().create_timer(0.4).timeout.connect(func():
			son_en_ecoute = false
		)
	)

func play_bgm(stream: AudioStream):
	if stream == null:
		return
	if musique_actuelle == stream and lecteur_bgm.playing:
		return
	musique_actuelle = stream
	lecteur_bgm.stream = stream
	lecteur_bgm.play()

func arreter_bgm():
	if lecteur_bgm:
		lecteur_bgm.stop()
	musique_actuelle = null

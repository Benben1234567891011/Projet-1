extends Node

var son_en_ecoute: bool = false
var bump = preload("res://Audio/bump.mp3")

var lecteur_bgm: AudioStreamPlayer = null
var musique_actuelle: AudioStream = null

var prochaine_musique: AudioStream = null

var tween_volume: Tween = null

func _ready() -> void:
	lecteur_bgm = AudioStreamPlayer.new()
	add_child(lecteur_bgm)
	lecteur_bgm.bus = "Music"

func play_sfx(stream: AudioStream):
	if stream == null:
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
	print("play_bgm(debut)")
	if stream == null:
		print("⚠️ PLAY_BGM : Le fichier audio reçu est NULL !")
		arreter_bgm()
		return
	if musique_actuelle == stream and lecteur_bgm.playing:
		return
	musique_actuelle = stream
	lecteur_bgm.stream = stream
	lecteur_bgm.volume_db = 0.0
	lecteur_bgm.play()
	print("play_bgm(fin)")

func arreter_bgm():
	if lecteur_bgm:
		lecteur_bgm.stop()
	musique_actuelle = null
	print("arreter_bgm()")

func pause_bgm():
	if lecteur_bgm == null: return
	
	if tween_volume and tween_volume.is_valid():
		tween_volume.kill()
	tween_volume = create_tween()
	tween_volume.tween_property(lecteur_bgm, "volume_db", -15.0, 0.4).set_trans(Tween.TRANS_SINE)
	print("🔉 BGM : Volume atténué pour le dialogue.")

func reprendre_bgm():
	if lecteur_bgm == null: return
	
	if tween_volume and tween_volume.is_valid():
		tween_volume.kill()
	tween_volume = create_tween()
	tween_volume.tween_property(lecteur_bgm, "volume_db", 0.0, 0.4).set_trans(Tween.TRANS_SINE)
	print("🔊 BGM : Volume restauré.")

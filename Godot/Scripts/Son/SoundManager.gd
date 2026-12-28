extends Node

var son_en_ecoute: bool = false
var bump = preload("res://Audio/se/bump.wav")
var jump = preload("res://Audio/se/jump.wav")
var obtained_a_key_item = preload("res://Audio/me/obtained a key item!.ogg")

var lecteur_bgm: AudioStreamPlayer = null
var musique_actuelle: AudioStream = null

var prochaine_musique: AudioStream = null

var tween_volume: Tween = null

var volume_actuel_sfx: float = 100.0
var volume_actuel_bgm: float = 100.0

var volume_piste_bgm: float = 100.0

func _ready() -> void:
	lecteur_bgm = AudioStreamPlayer.new()
	add_child(lecteur_bgm)
	lecteur_bgm.bus = "Music"
	
	changer_volume_sfx(volume_actuel_sfx)

func play_sfx(stream: AudioStream):
	if stream == null:
		return
	
	son_en_ecoute = true
	var player = AudioStreamPlayer.new()
	add_child(player)
	player.stream = stream
	player.bus = "SFX"
	
	var volume_base_sfx = 100.0
	
	var volume_final_pourcent = (volume_base_sfx * volume_actuel_sfx) / 10000.0
	player.volume_db = linear_to_db(volume_final_pourcent)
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
	volume_piste_bgm = 100.0
	rafraichir_le_son_bgm()
	lecteur_bgm.play()
	print("play_bgm(fin)")

func play_me(me_stream: AudioStream) -> void:
	if not me_stream: return
	pause_bgm()
	var player = AudioStreamPlayer.new()
	add_child(player)
	player.stream = me_stream
	player.bus = "SFX"
	
	var volume_base_sfx = 100.0
	
	var volume_final_pourcent = (volume_base_sfx * volume_actuel_sfx) / 10000.0
	player.volume_db = linear_to_db(volume_final_pourcent)
	player.play()
	await player.finished
	player.queue_free()
	reprendre_bgm()

func arreter_bgm():
	if lecteur_bgm:
		lecteur_bgm.stop()
	musique_actuelle = null
	print("arreter_bgm()")

func pause_bgm():
	volume_piste_bgm = 20.0
	rafraichir_le_son_bgm()
	print("🔉 BGM : Volume de la piste baissé à 20% pour le dialogue.")

func reprendre_bgm():
	volume_piste_bgm = 100.0
	rafraichir_le_son_bgm()
	print("🔊 BGM : Volume de la piste remis à 100%.")

func changer_volume_bgm(valeur_curseur: float):
	volume_actuel_bgm = valeur_curseur
	rafraichir_le_son_bgm()

func rafraichir_le_son_bgm():
	if lecteur_bgm == null: return
	var volume_final_pourcent = (volume_piste_bgm * volume_actuel_bgm) / 10000.0
	var db_cible = linear_to_db(volume_final_pourcent)
	if tween_volume and tween_volume.is_valid():
		tween_volume.kill()
	tween_volume = create_tween()
	tween_volume.tween_property(lecteur_bgm, "volume_db", db_cible, 0.3).set_trans(Tween.TRANS_SINE)

func changer_volume_sfx(valeur_curseur: float):
	volume_actuel_sfx = valeur_curseur
	print("💥 Volume SFX enregistré : ", volume_actuel_sfx, "%")

extends CanvasLayer

var _rect: ColorRect
var _mat: ShaderMaterial
var _en_transition: bool = false
var prochain_spawn: String = ""
var direction_arrivee: String = "bas"
var pos_joueur_x: String = ""
var pos_joueur_y: String = ""

enum Modes {NORMAL, IRIS, DIAGONAL_DIAMOND_SWEEP, DIAMOND, PIXELATE_DIMOND_SWEEP, TILE_BASED}

const SHADERS_PATHS = {
	Modes.NORMAL: "res://Scripts/Shaders/normal.gdshader",
	Modes.IRIS: "res://Scripts/Shaders/iris.gdshader",
	Modes.DIAGONAL_DIAMOND_SWEEP: "res://Scripts/Shaders/diagonal_diamond_sweep.gdshader",
	Modes.DIAMOND: "res://Scripts/Shaders/diamond.gdshader",
	Modes.PIXELATE_DIMOND_SWEEP: "res://Scripts/Shaders/pixelate_diamond_sweep.gdshader",
	Modes.TILE_BASED: "res://Scripts/Shaders/tile_based.gdshader"
}

# Called when the node enters the scene tree for the first time.
func _ready():
	# on se marque comme persistant
	process_mode = Node.PROCESS_MODE_ALWAYS
	
	# Cre le rectangle noir plein ecran
	layer = 11 # au dessus de tout
	_rect = ColorRect.new()
	_rect.color = Color(0, 0, 0, 0) # Transparent au debut
	_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_rect)
	_mat = ShaderMaterial.new()
	_rect.material = _mat

func changer_scene(chemin_scene: String, nom_spawn: String = "", mode: Modes = Modes.NORMAL, _direction_arrivee: String = ""):
	if _en_transition: return
	_en_transition = true
	prochain_spawn = nom_spawn
	if _direction_arrivee != "":
		direction_arrivee = _direction_arrivee
	
	var joueur = get_tree().current_scene.find_child("Joueur", true, false)
	if joueur:
		var mouvement = joueur.get_node("Mouvement")
		mouvement.est_a_l_arret()
		joueur.joueur_bloque = true
		joueur._bloquer_joueur(true)
		print("_bloquer_joueur appelle depuis le changer scene de transitionmanager")
	
	await transition_aller(mode)
	
	if SoundManager.musique_actuelle != SoundManager.prochaine_musique:
		SoundManager.arreter_bgm()
	
	#Lance le chargement en arriere plan
	if ResourceLoader.load_threaded_get_status(chemin_scene) == ResourceLoader.THREAD_LOAD_INVALID_RESOURCE:
		ResourceLoader.load_threaded_request(chemin_scene)
	
	# Attend que la scene soit bien installee
	var status = ResourceLoader.load_threaded_get_status(chemin_scene)
	while status != ResourceLoader.THREAD_LOAD_LOADED:
		await get_tree().create_timer(0.05).timeout
		status = ResourceLoader.load_threaded_get_status(chemin_scene)
	
	# Recupere la ressource et change de scene
	var nouvelle_scene = ResourceLoader.load_threaded_get(chemin_scene)
	get_tree().change_scene_to_packed(nouvelle_scene)
	
	await get_tree().process_frame
	
	print("🔄 TRANSITION : Scène changée, attente du joueur...")
	await get_tree().create_timer(0.1).timeout
	
	var joueur_new = get_tree().current_scene.find_child("Joueur", true, false)
	if joueur_new:
		joueur_new.joueur_bloque = true
		joueur_new._bloquer_joueur(true)
		print("🚶 TRANSITION : Joueur trouvé, attente du signal spawn_termine...")
		var timer_secu = get_tree().create_timer(1.0)
		if joueur_new.has_signal("spawn_termine"):
			await joueur_new.spawn_termine
		else:
			await timer_secu.timeout
	else:
		print("⚠️ TRANSITION : Joueur introuvable dans la nouvelle scène !")
	
	await tranistion_retour(mode)
	
	_en_transition = false
	
	var joueur_new_2 = get_tree().current_scene.find_child("Joueur", true, false)
	if joueur_new_2:
		if MessageManagerUI and MessageManagerUI.instance and MessageManagerUI.instance.dialogue_ouvert:
			joueur_new_2.joueur_bloque = true
			joueur_new_2._bloquer_joueur(true)
		else:
			await get_tree().create_timer(1).timeout
			joueur_new_2.joueur_bloque = false
			joueur_new_2._bloquer_joueur(false)

func transition_aller(mode: Modes = Modes.NORMAL):
	var shader_path: String = SHADERS_PATHS[mode]
	_mat.shader = load(shader_path)
	_mat.set_shader_parameter("progress", 0.0)
	var duration: float = 0.5
	if mode == Modes.NORMAL:
		duration = 1.0
	elif mode == Modes.IRIS:
		duration = 2.0
	elif mode == Modes.DIAGONAL_DIAMOND_SWEEP:
		duration = 2.0
	elif mode == Modes.DIAMOND:
		duration = 2.0
	elif mode == Modes.PIXELATE_DIMOND_SWEEP:
		duration = 2.0
	elif mode == Modes.TILE_BASED:
		duration = 2.0
	var t = create_tween()
	t.tween_property(_mat, "shader_parameter/progress", 1.0, duration).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN_OUT)
	await t.finished

func tranistion_retour(mode: Modes = Modes.NORMAL):
	var shader_path: String = SHADERS_PATHS[mode]
	_mat.shader = load(shader_path)
	_mat.set_shader_parameter("progress", 1.0)
	var duration: float = 0.5
	if mode == Modes.NORMAL:
		duration = 1.0
	elif mode == Modes.IRIS:
		duration = 2.0
	elif mode == Modes.DIAGONAL_DIAMOND_SWEEP:
		duration = 2.0
	elif mode == Modes.DIAMOND:
		duration = 2.0
	elif mode == Modes.PIXELATE_DIMOND_SWEEP:
		duration = 2.0
	elif mode == Modes.TILE_BASED:
		duration = 2.0
	var t = create_tween()
	t.tween_property(_mat, "shader_parameter/progress", 0.0, duration).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN_OUT)
	await t.finished

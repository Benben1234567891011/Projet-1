extends CanvasLayer

var _rect: ColorRect
var _en_transition: bool = false
var prochain_spawn: String = ""

const IRIS_SHADER = preload("res://Scripts/Shaders/iris.gdshader")

enum Modes {NORMAL, IRIS}

# Called when the node enters the scene tree for the first time.
func _ready():
	# on se marque comme persistant
	process_mode = Node.PROCESS_MODE_ALWAYS
	
	# Cre le rectangle noir plein ecran
	layer = 11 # au dessus de tout
	_rect = ColorRect.new()
	_rect.color = Color(0, 0, 0, 0) # Transparent au debut
	_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(_rect)
	_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE

func changer_scene(chemin_scene: String, nom_spawn: String = "", mode: Modes = Modes.NORMAL):
	if _en_transition: return
	_en_transition = true
	prochain_spawn = nom_spawn
	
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
			joueur_new_2.joueur_bloque = false
			joueur_new_2._bloquer_joueur(false)

func transition_aller(mode: Modes = Modes.NORMAL):
	if mode == Modes.NORMAL:
		# Fondu au noir
		var tween = create_tween()
		tween.tween_property(_rect, "color:a", 1.0, 0.3)
		await tween.finished
	elif mode == Modes.IRIS:
		_rect.color = Color(0, 0, 0, 1)
		var mat: ShaderMaterial = ShaderMaterial.new()
		mat.shader = IRIS_SHADER
		_rect.material = mat
		mat.set_shader_parameter("center", Vector2(0.5, 0.5))
		var t = create_tween()
		t.tween_method(func(v): mat.set_shader_parameter("radius", v), 1.5, 0.0, 2)
		await t.finished

func tranistion_retour(mode: Modes = Modes.NORMAL):
	if mode == Modes.NORMAL:
		# Fondu retour
		var tween2 = create_tween()
		tween2.tween_property(_rect, "color:a", 0.0, 0.3)
		await tween2.finished
	elif mode == Modes.IRIS:
		var mat: ShaderMaterial = ShaderMaterial.new()
		mat.shader = IRIS_SHADER
		_rect.material = mat
		mat.set_shader_parameter("center", Vector2(0.5, 0.5))
		var t = create_tween()
		t.tween_method(func(v): mat.set_shader_parameter("radius", v), 0.0, 1.5, 2)
		await t.finished
		_rect.material = null
		_rect.color = Color(0, 0, 0, 0)

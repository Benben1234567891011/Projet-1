extends CanvasLayer
class_name TransitionManager

static var instance: TransitionManager

var _rect: ColorRect
var _en_transition: bool = false


# Called when the node enters the scene tree for the first time.
func _ready():
	# Singleton manuel : si un autre existe deja, on se detruit
	if instance != null:
		queue_free()
		return
	instance = self
	
	# on se marque comme persistant
	process_mode = Node.PROCESS_MODE_ALWAYS
	
	# Cre le rectangle noir plein ecran
	layer = 11 # au dessus de tout
	_rect = ColorRect.new()
	if OS.get_environment("PROCHAIN_SPAWN") != "":
		_rect.color = Color(0, 0, 0, 1)
	else:
		_rect.color = Color(0, 0, 0, 0) # Transparent au debut
	_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(_rect)
	_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE

func changer_scene(chemin_scene: String, nom_spawn: String, stream: AudioStream = null):
	if _en_transition: return
	_en_transition = true
	OS.set_environment("PROCHAIN_SPAWN", nom_spawn)
	
	var joueur = Engine.get_main_loop().current_scene.find_child("Joueur", true, false)
	if joueur:
		joueur.joueur_bloque = true
		joueur._bloquer_joueur(true)
	
	# Fondu au noir
	var tween = create_tween()
	tween.tween_property(_rect, "color:a", 1.0, 0.3)
	await tween.finished
	SoundManager.arreter_bgm()
	
	#Lance le chargement en arriere plan
	if ResourceLoader.load_threaded_get_status(chemin_scene) == ResourceLoader.THREAD_LOAD_INVALID_RESOURCE:
		ResourceLoader.load_threaded_request(chemin_scene)
	
	# Attend que la scene soit bien installee
	var status = ResourceLoader.load_threaded_get_status(chemin_scene)
	while status != ResourceLoader.THREAD_LOAD_LOADED:
		await Engine.get_main_loop().create_timer(0.05).timeout
		status = ResourceLoader.load_threaded_get_status(chemin_scene)
	
	# Recupere la ressource et change de scene
	var nouvelle_scene = ResourceLoader.load_threaded_get(chemin_scene)
	Engine.get_main_loop().change_scene_to_packed(nouvelle_scene)
	
	await Engine.get_main_loop().create_timer(0.1).timeout
	
	var joueur_new = Engine.get_main_loop().current_scene.find_child("Joueur", true, false)
	if joueur_new:
		await joueur_new.spawn_termine
	
	# Fondu retour
	var tween2 = create_tween()
	tween2.tween_property(TransitionManager.instance._rect, "color:a", 0.0, 0.3)
	await tween2.finished
	
	_en_transition = false
	SoundManager.play_bgm(stream)
	
	var joueur_new_2 = Engine.get_main_loop().current_scene.find_child("Joueur", true, false)
	if joueur_new_2:
		joueur_new_2.joueur_bloque = false
		joueur_new_2._bloquer_joueur(false)

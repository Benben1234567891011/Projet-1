extends Node
class_name CinematiqueManager

var _en_cours: bool = false

func jouer(script: ScriptCinematique):
	if _en_cours: return
	if not script or script.etapes.is_empty(): return
	_en_cours = true
	_bloquer_joueur(true)
	await _executer_script(script)
	_bloquer_joueur(false)
	_en_cours = false

func _executer_script(script: ScriptCinematique):
	for etape in script.etapes:
		await _executer_etape(etape)

func _executer_etape(etape: EtapeCinematique):
	match etape.type:
		"DIALOGUE": await _etape_dialogue(etape)
		"DEPLACER_PNJ": await _etape_deplacer(etape, false)
		"DEPLACER_JOUEUR": await _etape_deplacer(etape, true)
		"ATTENDRE": await get_tree().create_timer(etape.duree_secondes).timeout
		"MODIFIER_ETAT": await _etape_modifier_etat(etape)
		"JOUER_ANIMATION": await _etape_jouer_animation(etape)

func _etape_dialogue(etape: EtapeCinematique):
	var manager = get_tree().root.find_child("MessageManager", true, false)
	if not manager: return
	manager.ouvrir_fenetre()
	manager.play_text(etape.nom_personnage, ":", etape.texte)
	await get_tree().create_timer(0.1).timeout
	while not Input.is_action_just_pressed("bouton_a"):
		await get_tree().process_frame
	Input.action_release("bouton_a")
	manager.fermer_fenetre()

func _etape_deplacer(etape: EtapeCinematique, est_joueur: bool):
	var cible: Node2D
	var sprite: Node2D
	var prefixe_milieu: String
	if est_joueur:
		cible = get_tree().get_first_node_in_group("Joueur")
		sprite = cible.get_node_or_null("AnimatedSprite2D")
		if sprite:
			prefixe_milieu = " "
	else:
		cible = get_tree().current_scene.find_child(etape.nom_noeud_cible, true, false)
		sprite = cible.get_node_or_null("Sprite")
		if sprite:
			prefixe_milieu = "_"
	if not cible: return
	
	var destination = Vector2(
		round(etape.position_cible.x) * 32.0,
		round(etape.position_cible.y) * 32.0
	)
	var diff = destination - cible.global_position
	var distance = cible.global_position.distance_to(destination)
	var duree = distance / etape.vitesse
	
	if sprite:
		var dir_str = "bas"
		if abs(diff.x) > abs(diff.y):
			dir_str = "droite" if diff.x > 0 else "gauche"
		else:
			dir_str = "bas" if diff.y > 0 else "haut"
		sprite.play("marche" + prefixe_milieu + dir_str)
	
	var tween = create_tween()
	tween.tween_property(cible, "global_position", destination, duree)
	await tween.finished
	
	if sprite:
		var dir_str = "bas"
		if abs(diff.x) > abs(diff.y):
			dir_str = "droite" if diff.x > 0 else "gauche"
		else:
			dir_str = "bas" if diff.y > 0 else "haut"
		sprite.play("idle" + prefixe_milieu + dir_str)

func _etape_modifier_etat(etape: EtapeCinematique):
	if etape.cle_etat == "": return
	var global = get_tree().root.find_child("Global", true, false)
	if global:
		global.set_etat(etape.cle_etat, etape.valeur_etat)
		
func _etape_jouer_animation(etape: EtapeCinematique):
	var noeud = get_tree().current_scene.find_child(etape.nom_noeud_cible, true, false)
	if not noeud: return
	var sprite = noeud.get_node_or_null("Sprite")
	if sprite:
		sprite.play(etape.nom_animation)
		
func _bloquer_joueur(bloquer: bool):
	for joueur in get_tree().get_nodes_in_group("Joueur"):
		joueur.joueur_bloque = bloquer
		joueur._bloquer_joueur(bloquer)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

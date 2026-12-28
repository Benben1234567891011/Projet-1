extends Node

var _en_cours: bool = false

func jouer(script: ScriptCinematique):
	print("jouer debut, _en_cours : ", _en_cours)
	if _en_cours: return
	if not script or script.etapes.is_empty(): return
	_en_cours = true
	await _executer_script(script)
	print("await termine")
	_en_cours = false
	print("jouer fin")

func _executer_script(script: ScriptCinematique):
	print("_executer_script debut")
	for etape in script.etapes:
		if etape:
			await etape.executer(self)
	print("_executer_script fin")

func _executer_etape(etape: EtapeCinematique):
	print("_executer_etape debut")
	#match etape.type:
		#"DIALOGUE": await _etape_dialogue(etape)
		#"DEPLACER_PNJ": await _etape_deplacer(etape, false)
		#"DEPLACER_JOUEUR": await _etape_deplacer(etape, true)
		#"ATTENDRE": await get_tree().create_timer(etape.duree_secondes).timeout
		#"MODIFIER_ETAT": await _etape_modifier_etat(etape)
		#"JOUER_ANIMATION_PNJ": await _etape_jouer_animation(etape, false)
		#"JOUER_ANIMATION_JOUEUR": await _etape_jouer_animation(etape, true)
		#"JOUER_ME": await _etape_jouer_me(etape)
	print("_executer_etape fin")

func _etape_dialogue(nom: String, texte: String):
	var manager = get_tree().root.find_child("MessageManager", true, false)
	if not manager: return
	manager.ouvrir_fenetre()
	manager.play_text(nom, ":", texte)
	
	await get_tree().process_frame
	if manager.has_method("forcer_fin_defilement") and manager.est_en_train_de_defiler:
		while manager.est_en_train_de_defiler:
			if Input.is_action_just_pressed("bouton_a"):
				manager.forcer_fin_defilement()
				Input.action_release("bouton_a")
			await get_tree().process_frame
	while not Input.is_action_just_pressed("bouton_a"):
		await get_tree().process_frame
	Input.action_release("bouton_a")
	manager.fermer_fenetre()

func _etape_deplacer(nom_noeud_cible: String, position_cible: Vector2, vitesse: float, est_joueur: bool):
	print("_etape_deplacer debut")
	var cible: CharacterBody2D
	var composant_mouvement: Node
	if est_joueur:
		cible = get_tree().get_first_node_in_group("Joueur")
		if cible:
			composant_mouvement = cible.get_node_or_null("Mouvement")
	else:
		cible = get_tree().root.find_child(nom_noeud_cible, true, false)
		if not cible:
			cible = get_tree().current_scene.find_child(nom_noeud_cible, true, false)
		if cible:
			composant_mouvement = cible.get_node_or_null("MouvementPNJ")
	if not cible:
		print("ERREUR : Impossible de trouver la cible nommée : ", nom_noeud_cible)
		return
	if not composant_mouvement:
		print("ERREUR : Impossible de trouver le MouvementPNJ de la cible nommée : ", nom_noeud_cible)
		return
	if not est_joueur and "etat_actuel" in cible:
		cible.etat_actuel = 1
	if not est_joueur and "est_en_train_de_marcher" in cible:
		cible.est_en_train_de_marcher = true
	var destination_finale = position_cible
	
	while cible.global_position.distance_to(destination_finale) > 1.0:
		if composant_mouvement.est_en_marche:
			await get_tree().process_frame
			continue
		var diff = destination_finale - cible.global_position
		var input_vector = Vector2.ZERO
		if abs(diff.x) > abs(diff.y):
			input_vector = Vector2(sign(diff.x), 0)
		else:
			input_vector = Vector2(0, sign(diff.y))
		if input_vector != Vector2.ZERO:
			var position_avant_mouvement = cible.global_position
			await composant_mouvement.ecouter_input_continu(input_vector)
			await get_tree().process_frame
			if cible.global_position == position_avant_mouvement and not composant_mouvement.est_en_marche:
				print("⚠️ [Cinematique] Le personnage est bloqué par une collision ! Fin forcée du déplacement.")
				break
		else:
			break
	composant_mouvement.est_en_marche = false
	composant_mouvement.est_a_l_arret()
	if not est_joueur:
		if "position_initiale" in cible:
			cible.position_initiale = destination_finale
		if "etat_actuel" in cible:
			cible.etat_actuel = 0
		if "est_en_train_de_marcher" in cible:
			cible.est_en_train_de_marcher = false
	if not est_joueur and cible.has_method("sauvegarder_etat_pnj"):
		cible.sauvegarder_etat_pnj()
		print("sauvegarder_etat_pnj dpuis CinematiqueManager.etape_deplacer")
	print("_etape_deplacer fin")

func _etape_modifier_etat(cle_etat: String, valeur_etat: Variant):
	if cle_etat == "": return
	Global.set_etat(cle_etat, valeur_etat)
		
func _etape_jouer_animation(nom_noeud_cible, nom_animation, est_joueur: bool):
	var cible: CharacterBody2D
	var composant_mouvement: Node
	if est_joueur:
		cible = get_tree().get_first_node_in_group("Joueur")
		if cible:
			composant_mouvement = cible.get_node_or_null("Mouvement")
	else:
		cible = get_tree().root.find_child(nom_noeud_cible, true, false)
		if not cible:
			cible = get_tree().current_scene.find_child(nom_noeud_cible, true, false)
		if cible:
			composant_mouvement = cible.get_node_or_null("MouvementPNJ")
	if not cible or not composant_mouvement:
		print("ERREUR : Impossible de trouver la cible nommée : ", nom_noeud_cible)
		return
	await composant_mouvement.jouer_animation_cinematique(nom_animation)

func _bloquer_joueur(bloquer: bool):
	for joueur in get_tree().get_nodes_in_group("Joueur"):
		joueur.joueur_bloque = bloquer
		joueur._bloquer_joueur(bloquer)

func _etape_jouer_me(me_stream: AudioStream = null):
	print("_etape_jouer_me debut")
	if me_stream == null: return
	await SoundManager.play_me(me_stream)
	print("_etape_jouer_me fin")

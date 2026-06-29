extends CharacterBody2D

# ======================================================
# --- CONFIGURATION --- (exportée dans l'inspecteur)
# ======================================================
@export var fiche: FichePNJ
@export var distance_vision: int = 4
@export var vitesse_marche : float = 64.0

const TAILLE_CASE: float = 32.0

# ======================================================
# --- VARIABLES D'ETAT ---
# ======================================================
var etape_actuelle: EtapeDialogue    # L'étape de dialogue en cours 
var categorie_actuelle: String = "dialogue_debut"
var chemin_arbre: String = "0"

var quete_completee: bool = false
var est_en_dialogue: bool = false
var est_en_train_de_marcher : bool = false
var cible_marche : Vector2 = Vector2.ZERO
var position_initiale: Vector2        # Position de départ snappée à la grille
var direction_initiale: String
var peut_combattre: bool = true
var timers_actifs: Dictionary = {}
var manager_ui: MessageManagerUI # Variable pour stocker le manager
var saisie_clavier_virtuel: SaisieClavierVirtuel
enum State {IDLE, WALKING, DIALOGUE, RETURNING}
var etat_actuel: State = State.IDLE

var _en_attente_condition: bool = false
var _coolldown_detection: bool = false       # Empêche la redétection pendant le retour
var _est_a_sa_place: bool = true
var _zones_blocage_actives: Array[Area2D] = []
var _zones_declenchement_actives: Array[Area2D] = []

var _bouton_a_relache: bool = false

var est_en_modif_etape_evenement_condition: bool = false

var _action_en_cours: bool = false

@onready var sprite = $Sprite
@onready var raycast = $RayCast2D

# ======================================================
# --- INITIALISATION ---
# ======================================================

func _ready():
	sprite.scale = Vector2(2, 2)
	manager_ui = get_tree().root.find_child("MessageManager", true, false)
	saisie_clavier_virtuel = get_tree().root.find_child("SaisieClavierVirtuel", true, false)
	
	position_initiale = Vector2(
		round(global_position.x / 32.0) * 32.0,
		round(global_position.y / 32.0) * 32.0
	)
	if fiche:
		if fiche.sauvegarde_active and Global.personnage_actif and Global.save_pnjs.has(get_tree().current_scene.name) and Global.save_pnjs[get_tree().current_scene.name].has(name):
			charger_etat_pnj()
			_verifier_les_regles_globales()
			_actualiser_etape_par_index()
		else:
			_verifier_les_regles_globales()
			_actualiser_etape_par_index()
			print("_actualiser_etape_par_index() appele depuis _rteady de pnj")
			direction_initiale = fiche.direction_depart
			configurer_vision(direction_initiale)
			_maj_animation("idle")
	_verifier_condition_presence()

func _verifier_condition_presence():
	if not fiche or not fiche.condition_presence: return
	
	var cp = fiche.condition_presence
	if cp.cle_etat == "": return
	
	var global = get_tree().root.find_child("Global", true, false)
	if not global: return
	
	if global.get_etat(cp.cle_etat) != cp.valeur_attendue: return
	
	match cp.action:
		"CACHER":
			hide()
			set_process(false)
			set_physics_process(false)
		"SUPPRIMER":
			queue_free()
		"DEPLACER":
			global_position = cp.position_cible * 32

func _actualiser_etape_par_index():
	if not fiche: return
	var point_entree = null
	for s in fiche.scenarios:
		if s.nom_scenario == categorie_actuelle:
			point_entree = s.premiere_etape
			break
	if not point_entree and fiche.scenarios.size() > 0:
		point_entree = fiche.scenarios[0].premiere_etape
		categorie_actuelle = fiche.scenarios[0].nom_scenario
	if not point_entree: return
	var etape_temp = point_entree
	var segments = chemin_arbre.split(".")
	for i in range(segments.size()):
		var segment = segments[i]
		var valeur = segment.to_int() if i % 2 == 0 else segment.substr(1).to_int()
		if i % 2 == 0:
			for step in range(valeur):
				if etape_temp and etape_temp.etape_suivante:
					etape_temp = etape_temp.etape_suivante
				else:
					break
		else:
			if segments[i].begins_with("c"):
				if etape_temp and valeur < etape_temp.etapes_choix.size() and etape_temp.etapes_choix[valeur] != null:
					etape_temp = etape_temp.etapes_choix[valeur]
				else:
					break
			elif segments[i].begins_with("e"):
				if etape_temp and valeur < etape_temp.etapes_conditions_evenements.size() and etape_temp.etapes_conditions_evenements[valeur] != null:
					etape_temp = etape_temp.etapes_conditions_evenements[valeur]
				else:
					break
	etape_actuelle = etape_temp
	if etape_actuelle:
		var nom_map = get_tree().current_scene.scene_file_path
		if etape_actuelle.scenes_interdites.has(nom_map):
			disparaitre()
			print("disparaitre() depuis scene_interdites", fiche.nom)
		else:
			var action_disparaitre = false
			for action in etape_actuelle.actions_instantes:
				if action is ActionDisparaitre:
					action_disparaitre = true
					break
			if not action_disparaitre:
				for action in etape_actuelle.actions_sequentielles:
					if action is ActionDisparaitre:
						action_disparaitre = true
						break
			if not action_disparaitre:
				apparaitre()
				print("apparaitre() depuis scene_interdites", fiche.nom)
	_mettre_a_jour_zones_blocage()
	_mettre_a_jour_zones_declenchement()
	if etape_actuelle:
		raycast.enabled = etape_actuelle.detection_raycast
		configurer_vision(etape_actuelle.direction)
	sauvegarder_etat_pnj()

# ======================================================
# --- BOUCLES PRINCIPALES ---
# ======================================================
		
func _process(_delta):
	if not etape_actuelle: return
	if _action_en_cours: return
	if etape_actuelle.conditions_evenements.size() > 0:
		for i in range(etape_actuelle.conditions_evenements.size()):
			var cond = etape_actuelle.conditions_evenements[i]
			if _verifier_les_conditions(cond):
				print("_verifier_les_conditions(cond)")
				if i < etape_actuelle.etapes_conditions_evenements.size() and etape_actuelle.etapes_conditions_evenements[i] != null:
					var suffixe_cible = ".e" + str(i) + ".0"
					if not chemin_arbre.ends_with(suffixe_cible):
						print("i < etape_actuelle.etapes_conditions_evenements.size()")
						chemin_arbre += ".e" + str(i) + ".0"
						print("📍 Nouveau chemin dialogue appliqué : ", chemin_arbre)
						_actualiser_etape_par_index()
						sauvegarder_etat_pnj()
						if not est_en_dialogue:
							for action in etape_actuelle.actions_instantes:
								if action: action.executer(self)
						break
	# Gère les boutons A/B pendant un dialogue actif
	if not est_en_dialogue:
		_verifier_les_regles_globales()
		return
	if est_en_train_de_marcher: return
	if not MessageManagerUI.instance.dialogue_ouvert: return
	
	if not _bouton_a_relache:
		if Input.is_action_just_released("bouton_a") or not Input.is_action_just_pressed("bouton_a"):
			_bouton_a_relache = true
		return
	if Input.is_action_just_pressed("bouton_a"):
		valider_ou_continuer()
		Input.action_release("bouton_a")
	elif Input.is_action_just_pressed("bouton_b"):
		# B interdit si COMBAT ou si l'etape a des zones de blocage
		if not etape_actuelle.bloquer_bouton_b:
			if etape_actuelle and etape_actuelle.action_type != "COMBAT" \
			and etape_actuelle.zones_blocage.is_empty():
				quitter_dialogue()
				Input.action_release("bouton_b")

func _physics_process(_delta):
	if CinematiqueManager and CinematiqueManager._en_cours: return
	if etat_actuel == State.IDLE and etape_actuelle and etape_actuelle.detection_raycast:
		_detecter_joueur()

func _verifier_les_regles_globales():
	if not fiche or fiche.regles_globales.is_empty(): return
	var meilleure_regle: RegleScenarioGlobal = null
	for regle in fiche.regles_globales:
		if regle.condition and _verifier_les_conditions(regle.condition):
			if meilleure_regle == null or regle.priorite > meilleure_regle.priorite:
				meilleure_regle = regle
	if meilleure_regle:
		if categorie_actuelle != meilleure_regle.nom_scenario_cible and chemin_arbre == meilleure_regle.chemin_cible: return
		print("🧠 [CERVEAU PNJ] Switch Global vers : ", meilleure_regle.nom_scenario_cible)
		_action_en_cours = true
		categorie_actuelle = meilleure_regle.nom_scenario_cible
		chemin_arbre = meilleure_regle.chemin_cible
		_actualiser_etape_par_index()
		sauvegarder_etat_pnj()
		if not est_en_dialogue:
			for action in etape_actuelle.actions_instantes:
				if action: await action.executer(self)
		_action_en_cours = false

func _verifier_les_conditions(condition: ConditionEvenement) -> bool:
	if condition.nom_variable == "" or condition.valeur_cible == null: return false
	if not Global.personnage_actif: return false
	var valeur_actuelle: Variant = null
	var variable_existe: bool = false
	if condition.emplacement == "etat_jeu":
		if ("etat_jeu" in Global.personnage_actif) and Global.personnage_actif.etat_jeu.has(condition.nom_variable):
			valeur_actuelle = Global.personnage_actif.etat_jeu[condition.nom_variable]
			variable_existe = true
	elif condition.emplacement == "fiche_personnage":
		if condition.nom_variable in Global.personnage_actif:
			valeur_actuelle = Global.personnage_actif.get(condition.nom_variable)
			variable_existe = true
	if not variable_existe: return false
	var cette_condition_est_vraie: bool = false
	match condition.comparateur:
		"égal à (==)":
			cette_condition_est_vraie = (valeur_actuelle == condition.valeur_cible)
		"différent de (!=)":
			cette_condition_est_vraie = (valeur_actuelle != condition.valeur_cible)
		"supérieur à (>)":
			cette_condition_est_vraie = (valeur_actuelle > condition.valeur_cible)
		"inférieur à (<)":
			cette_condition_est_vraie = (valeur_actuelle < condition.valeur_cible)
		"supérieur ou égal (>=)":
			cette_condition_est_vraie = (valeur_actuelle >= condition.valeur_cible)
		"inférieur ou égal (<=)":
			cette_condition_est_vraie = (valeur_actuelle <= condition.valeur_cible)
	if cette_condition_est_vraie: return true
	return false

# ======================================================
# --- SYSTEME DE DETECTION & INTERACTION PAR RAYCAST ---
# ======================================================
		
func _detecter_joueur():
	if _coolldown_detection or etat_actuel != State.IDLE: return
	if not peut_combattre: return
	if not raycast.is_colliding(): return
	var objet = raycast.get_collider()
	if not objet or not objet.is_in_group("Joueur"): return
	if MessageManagerUI.instance and MessageManagerUI.instance.dialogue_ouvert: return
	
	_bloquer_joueur(true)
			
	var ma_grille_pos = global_position.snapped(Vector2(32, 32))
	var joueur_grille_pos = objet.global_position.snapped(Vector2(32, 32))
	var diff = ma_grille_pos - joueur_grille_pos
	var dir_joueur = Vector2.ZERO
	
	if abs(diff.x) > abs(diff.y):
		dir_joueur.x = sign(diff.x)
	else:
		dir_joueur.y = sign(diff.y)
	
	var point_arret = joueur_grille_pos + (dir_joueur * 32.0)
	
	if point_arret == global_position:
		_coolldown_detection = true
		if not est_en_dialogue:
			if _en_attente_condition:
				interagir()
			else:
				_demarrer_dialogue_depuis_raycast(objet)
		return
		
	_orienter_vers(objet.global_position)
	marcher_vers(point_arret)
	_est_a_sa_place = false
			
func _demarrer_dialogue_depuis_raycast(objet: Node2D):
	SoundManager.pause_bgm()
	est_en_dialogue = true
	
	_bloquer_joueur(true)
	
	etat_actuel = State.DIALOGUE
	raycast.enabled = false
	
	_orienter_vers(objet.global_position)
	_orienter_joueur_vers_nous(objet)
	# Attend que A soit relaché pour ne pas sauter la premiere replique
	await get_tree().process_frame
	afficher_etape_actuelle()
			
func interagir(est_auto: bool = false):
	# Appelé par joueur_logique quand le joueur appuie sur A devant un PNJ
	SoundManager.pause_bgm()
	if _en_attente_condition:
		est_en_dialogue = true
		_bloquer_joueur(true)
		var joueur = get_tree().get_first_node_in_group("Joueur")
		if joueur:
			_orienter_vers(joueur.global_position)
			_orienter_joueur_vers_nous(joueur)
		if _verifier_si_condition_ok():
			_en_attente_condition = false
			var cond = etape_actuelle.condition_pour_suivant
			if cond and cond.temps_secondes > 0 and cond.type_condition != "TEMPS_ECOULE":
				afficher_etape_actuelle()
				lancer_timer_custom("CONDITION_STEP", cond.temps_secondes, cond.mode_declenchement == "POP_UP_AUTO")
				await timers_actifs["CONDITION_STEP"].timeout
			_appliquer_saut_etape()
			afficher_etape_actuelle()
		else:
			manager_ui.ouvrir_fenetre()
			manager_ui.play_text(str(fiche.nom), " : ", "Reviens me voir plus tard...")
			await get_tree().create_timer(1.5).timeout
			quitter_dialogue()
		return

	if est_en_dialogue: return
	
	Input.action_release("bouton_a")

	est_en_dialogue = true
	_bloquer_joueur(true)
	var joueur = get_tree().get_first_node_in_group("Joueur")
	if joueur:
		_orienter_vers(joueur.global_position)
		_orienter_joueur_vers_nous(joueur)
	_actualiser_etape_par_index()
	if est_auto:
		_bouton_a_relache = true
	else:
		_bouton_a_relache = false
	afficher_etape_actuelle()

# ======================================================
# --- LOGIQUE DES DIALOGUES ---
# ======================================================
			
func afficher_etape_actuelle():
	if not etape_actuelle or not manager_ui:
		quitter_dialogue()
		return
	_action_en_cours = true
	for action in etape_actuelle.actions_instantes:
		if action: action.executer(self)
	if etape_actuelle.texte.strip_edges() == "":
		await manager_ui.ouvrir_fenetre()
		manager_ui.visible = false
	else:
		manager_ui.ouvrir_fenetre()
		manager_ui.play_text(str(fiche.nom.replace("{nom_rival}", Global.personnage_actif.rival_nom if Global.personnage_actif else "Rival")), " : ", str(etape_actuelle.texte).replace("{nom}", Global.personnage_actif.nom if Global.personnage_actif else "mon enfant").replace("{nom_rival}", Global.personnage_actif.rival_nom if Global.personnage_actif else "Rival"))
		while manager_ui.est_en_train_de_defiler:
			await get_tree().process_frame
	await _executer_action(etape_actuelle.actions_sequentielles)
	if etape_actuelle.passer_direct_a_la_suite == true:
		_action_en_cours = false
		valider_ou_continuer()
		return
	if etape_actuelle.choix.size() > 0:
		manager_ui.afficher_les_choix(etape_actuelle.choix, etape_actuelle.idx_negatif, self)
	_action_en_cours = false

func valider_ou_continuer():
	if not manager_ui: return
	# Si le texte defile encore, on le finit instantanement
	if manager_ui.est_en_train_de_defiler:
		manager_ui.forcer_fin_defilement()
		return
	if not est_en_dialogue: return
		
	var cond = etape_actuelle.condition_pour_suivant
		
	if not cond or cond.type_condition == "AUCUNE":
		if cond and cond.temps_secondes > 0:
			# Condition temporelle -> ferme le dialogue et lance le timer
			quitter_dialogue()
			lancer_timer_custom("CONDITION_STEP", cond.temps_secondes, cond.mode_declenchement == "POP_UP_AUTO")
		else:
			# Pas de condition -> passe à l'etape suivante directement
			_appliquer_saut_etape()
			if etape_actuelle and est_en_dialogue:
				afficher_etape_actuelle()
		return
	
	quitter_dialogue()
	_en_attente_condition = true
	
	match cond.type_condition:
		"INTERACTION": pass
		"COMBAT_VICTOIRE": pass
		"TEMPS_ECOULE":
			lancer_timer_custom("CONDITION_STEP", cond.temps_secondes, cond.mode_declenchement == "POP_UP_AUTO")
		"OBJET": pass # A relier plus tard au futur systeme d'inventaire

func traiter_reponse_choix(index_choisi: int):
	print("🎯 Choix reçu par le PNJ : index ", index_choisi)
	_bouton_a_relache = false
	await _executer_action(etape_actuelle.actions_sequentielles)
	if index_choisi < etape_actuelle.etapes_choix.size() and etape_actuelle.etapes_choix[index_choisi] != null:
		print("➡️ Embranchement vers l'étape de choix dédiée")
		chemin_arbre += ".c" + str(index_choisi) + ".0"
		print("📍 Nouveau chemin dialogue appliqué : ", chemin_arbre)
		_actualiser_etape_par_index()
		sauvegarder_etat_pnj()
		if est_en_dialogue:
			print("afficher atepe actuelle pares choix")
			afficher_etape_actuelle()
	else:
		print("➡️ Aucun embranchement spécifique, saut à l'étape suivante globale")
		_appliquer_saut_etape()
		if etape_actuelle and est_en_dialogue:
			afficher_etape_actuelle()
	Input.action_release("bouton_a")

func _saisie_texte(longueur_min: int, longueur_max: int, nom_variable: String, emplacement: String):
	_bouton_a_relache = true
	saisie_clavier_virtuel.longueur_min = longueur_min
	saisie_clavier_virtuel.longueur_max = longueur_max
	while Input.is_action_pressed("bouton_a"):
		await get_tree().process_frame
	while not Input.is_action_pressed("bouton_a"):
		await get_tree().process_frame
	Input.action_release("bouton_a")
	saisie_clavier_virtuel.ouvrir()
	manager_ui.visible = false
	var texte_entre = await saisie_clavier_virtuel.texte_saisie_valide
	saisie_clavier_virtuel.fermer()
	manager_ui.visible = true
	get_tree().root.set_input_as_handled()
	var texte_propre = texte_entre.strip_edges()
	if texte_propre == "": return
	var nom_var = nom_variable
	if emplacement == "etat_jeu":
		if not "etat_jeu" in Global.personnage_actif or Global.personnage_actif.etat_jeu == null:
			Global.personnage_actif.etat_jeu = {}
		Global.personnage_actif.etat_jeu[nom_var] = texte_propre
		print("Sauvegardé dans etat_jeu -> ", nom_var, " = ", texte_propre)
	elif emplacement == "fiche_personnage":
		if nom_var in Global.personnage_actif:
			Global.personnage_actif.set(nom_var, texte_propre)
			print("Sauvegardé dans fiche_personnage -> ", nom_var, " = ", texte_propre)
		else:
			print("Erreur : La variable '", nom_var, "' n'existe pas dans la Fiche Personnage.")
	Input.action_release("bouton_a")

func disparaitre():
	if est_en_dialogue:
		quitter_dialogue()
	visible = false
	$Collision.disabled = true
	$ZoneInteraction/CollisionShape2D.disabled = true

func apparaitre():
	visible = true
	$Collision.disabled = false
	$ZoneInteraction/CollisionShape2D.disabled = false
	for zone in _zones_declenchement_actives:
		zone.set_deferred("monitoring", true)
		zone.set_deferred("monitorable", true)

func interagir_autre_pnj(nom_pnj_cible: String, nouveau_scenario: String, nouveau_chemin: String, faire_parler_immediatement: bool):
	var scene_actuelle = get_tree().current_scene
	var cible = scene_actuelle.find_child(nom_pnj_cible, true, false)
	if cible and cible.has_method("piloter_pnj_externe"):
		print("📡 [RADIO] ", name, " envoie un ordre à ", nom_pnj_cible)
		if faire_parler_immediatement and est_en_dialogue:
			sauvegarder_etat_pnj()
			quitter_dialogue()
			await get_tree().process_frame
		cible.piloter_pnj_externe(nouveau_scenario, nouveau_chemin, faire_parler_immediatement)
	else :
		print("❌ [RADIO] Cible introuvable ou non-pilotable : ", nom_pnj_cible)

func piloter_pnj_externe(nouveau_scenario: String, nouveau_chemin: String, lancer_dialogue: bool):
	if nouveau_scenario != "":
		for scenario in fiche.scenarios:
			if scenario.nom_scenario == nouveau_scenario:
				categorie_actuelle = scenario.nom_scenario
				break
	chemin_arbre = nouveau_chemin
	_actualiser_etape_par_index()
	sauvegarder_etat_pnj()
	if lancer_dialogue:
		await get_tree().process_frame
		interagir(true)

func _executer_action(actions: Array[ActionPNJData], montrer_ou_non_texte: bool = false, not_en_cours: bool = false):
	if actions.size() == 0: return
	_action_en_cours = true
	print("🎬 Lancement de la séquence d'actions...")
	for action in actions:
		if not action: continue
		if montrer_ou_non_texte:
			if action.cacher_boite_message: manager_ui.visible = false
			elif action.cacher_boite_message != true:
				manager_ui.visible = true
				if action.modifier_le_texte:
					manager_ui.play_text(str(fiche.nom.replace("{nom_rival}", Global.personnage_actif.rival_nom)), " : ", action.nouveau_texte)
				else :
					manager_ui.play_text(str(fiche.nom.replace("{nom_rival}", Global.personnage_actif.rival_nom if Global.personnage_actif else "Rival")), " : ", str(etape_actuelle.texte).replace("{nom}", Global.personnage_actif.nom if Global.personnage_actif else "mon enfant").replace("{nom_rival}", Global.personnage_actif.rival_nom if Global.personnage_actif else "Rival"))
				while manager_ui.est_en_train_de_defiler:
					await get_tree().process_frame
		await action.executer(self)
	_action_en_cours = false
	# Dispatcher central des actions selon le type de l'etape actuelle
	#if not etape_actuelle: return
	#match etape_actuelle.action_type:
		#"AUCUNE": pass
		#"BLOQUER_PASSAGE":
			#await _action_bloquer_passage()
		#"DONNER_OBJET": pass # A implementer
		#"COMBAT": pass # Géré ailleurs
		#"QUETE": pass # A implementer
		#"MODIFIER_ETAT": _action_modifier_etat()
		#"DECLENCHER_CINEMATIQUE": await _action_declencher_cinematique()
		#"SAISIE_TEXTE": await _saisie_texte()
		#"DISPARAITRE":
			#if est_en_dialogue:
				#quitter_dialogue()
			#await disparaitre()

# ======================================================
# --- VERIFICATION DES CONDITIONS --- (chaîne recursive)
# ======================================================

func _verifier_si_condition_ok() -> bool:
	# Retourne true si au moins une condition de la chaine est remplie
	if not etape_actuelle.condition_pour_suivant:
		return true
	return _verifier_condition_chaine(etape_actuelle.condition_pour_suivant)
		
func _verifier_condition_chaine(cond: ConditionDialogue) -> bool:
	if not cond: return false
	var resultat = false
	match cond.type_condition:
		"AUCUNE": resultat = true
		"INTERACTION": resultat = true
		"COMBAT_VICTOIRE": resultat = !peut_combattre
		"TEMPS_ECOULE": resultat = not timers_actifs.has("CONDITION_STEP")
		"OBJET": resultat = false # A relier plus tard au futur systeme d'inventaire
	if resultat: return true
	if cond.condition_suivante:
		return _verifier_condition_chaine(cond.condition_suivante)
	return false
		
func _appliquer_saut_etape():
	# Saute à la bonne etape selon la première condition remplie
	var cond = _trouver_condition_remplie(etape_actuelle.condition_pour_suivant)
	if not cond or cond.destination_type == "ETAPE_SUIVANTE":
		var segments = chemin_arbre.split(".")
		var dernier_idx = segments.size() - 1
		var nouvelle_valeur = segments[dernier_idx].to_int() + 1
		segments[dernier_idx] = str(nouvelle_valeur)
		chemin_arbre = ".".join(segments)
	else:
		if cond.nom_scenario_cible != "":
			for scenario in fiche.scenarios:
				if cond.nom_scenario_cible == scenario.nom_scenario:
					categorie_actuelle = cond.nom_scenario_cible
		chemin_arbre = cond.index_etape
	_actualiser_etape_par_index()
	sauvegarder_etat_pnj()
	if not etape_actuelle:
		quitter_dialogue()

func _trouver_condition_remplie(cond: ConditionDialogue) -> ConditionDialogue:
	# Retourne la premiere condition remplie dans la chaîne
	if not cond: return null
	var resultat = false
	match cond.type_condition:
		"AUCUNE": resultat = true
		"INTERACTION": resultat = true
		"COMBAT_VICTOIRE": resultat = !peut_combattre
		"TEMPS_ECOULE": resultat = not timers_actifs.has("CONDITION_STEP")
		"OBJET": resultat = false
	if resultat: return cond
	if cond.condition_suivante:
		return _trouver_condition_remplie(cond.condition_suivante)
	return cond
	
# ======================================================
# --- MOUVEMENTS ET ORIENTATION ---
# ======================================================

func marcher_vers(destination: Vector2):
	if etat_actuel == State.WALKING: return
	cible_marche = Vector2(
		round(destination.x / 32.0) * 32.0,
		round(destination.y / 32.0) * 32.0
	)
	est_en_train_de_marcher = true
	etat_actuel = State.WALKING
	sprite.play("marche_" + _calculer_direction_string(destination - global_position))
	
	var distance = global_position.distance_to(cible_marche)
	var duree = distance / vitesse_marche
	
	var tween = create_tween()
	tween.tween_property(self, "global_position", cible_marche, duree).set_trans(Tween.TRANS_LINEAR)
	await tween.finished
	
	if CinematiqueManager and CinematiqueManager._en_cours:
		est_en_train_de_marcher = false
		etat_actuel = State.IDLE
		position_initiale = global_position
		_maj_animation("idle")
	else:
		s_arreter()
	
func s_arreter():
	est_en_train_de_marcher = false
	etat_actuel = State.IDLE
	velocity = Vector2.ZERO
	cible_marche = Vector2(-9999, -9999)
	
	if global_position.distance_to(position_initiale) < 5:
		# Le PNJ est revenu a sa place initiale
		_est_a_sa_place = true 
		_orienter_vers_string(direction_initiale)
		sauvegarder_etat_pnj()
		return
			
	# Le PNJ vient d'arriver devant le joueur -> démarre le dialogue
	_maj_animation("idle")
	if _en_attente_condition:
		interagir()
		return
	est_en_dialogue = true
	etat_actuel = State.DIALOGUE
	raycast.enabled = false
	_bloquer_joueur(true)
	var joueur = get_tree().get_first_node_in_group("Joueur")
	if joueur:
		_orienter_vers(joueur.global_position)
		_orienter_joueur_vers_nous(joueur)
	await get_tree().process_frame
	afficher_etape_actuelle()

func _orienter_vers(pos: Vector2):
	sprite.play("turn_" + _calculer_direction_string(pos - global_position))
	
func _orienter_vers_string(dir: String):
	sprite.play("turn_" + dir)

func _calculer_direction_string(diff: Vector2) -> String:
	if abs(diff.x) > abs(diff.y):
		return "droite" if diff.x > 0 else "gauche"
	else:
		return "bas" if diff.y > 0 else "haut"
		
func _orienter_joueur_vers_nous(joueur: Node2D):
	var mouvement = joueur.get_node_or_null("Mouvement")
	var sprite_joueur = joueur.get_node_or_null("AnimatedSprite2D")
	if not mouvement: return
	var diff = global_position - joueur.global_position
	var dir = Vector2.ZERO
	
	if abs(diff.x) > abs(diff.y):
		dir.x = sign(diff.x)
	else:
		dir.y = sign(diff.y)
		
	mouvement.derniere_direction = dir
	
	if sprite_joueur and sprite_joueur.has_method("play"):
		var dir_str = _calculer_direction_string(dir)
		sprite_joueur.play("idle " + dir_str)
		
func _bloquer_joueur(bloquer: bool):
	for joueur in get_tree().get_nodes_in_group("Joueur"):
		joueur.joueur_bloque = bloquer
		joueur._bloquer_joueur(bloquer)
		
# ======================================================
# --- GESTION DES TIMERS ---
# ======================================================

func lancer_timer_custom(nom: String, duree: float, popup_auto: bool = false):
	var t = get_tree().create_timer(duree)
	timers_actifs[nom] = t
	await t.timeout
	timers_actifs.erase(nom)
	if popup_auto:
		_declencher_popup_securise()

func _declencher_popup_securise():
	while MessageManagerUI.instance.box.visible:
		await get_tree().create_timer(0.5).timeout
	_bloquer_joueur(true)
	_appliquer_saut_etape()
	est_en_dialogue = true
	afficher_etape_actuelle()
	
# ======================================================
# --- GESTION DU BLOCAGE DE PASSAGE ---
# ======================================================

func _mettre_a_jour_zones_blocage():
	# suppime les zones de l'etape prcedente et crée celles de l'etape actuelle
	for zone in _zones_blocage_actives:
		zone.queue_free()
	_zones_blocage_actives.clear()
	
	if not etape_actuelle or etape_actuelle.zones_blocage.is_empty(): return
	
	for data in etape_actuelle.zones_blocage:
		var area = Area2D.new()
		var shape = CollisionShape2D.new()
		var rect = RectangleShape2D.new()
		rect.size = data.taille * 32
		shape.shape = rect
		area.add_child(shape)
		# Position depuis le coin supérieur gauche + demi-taille pour centrer
		area.position = (data.position * 32) + (data.taille * 8)
		area.collision_layer = 3
		area.collision_mask = 1
		add_child(area)
		_zones_blocage_actives.append(area)

func _action_bloquer_passage():
	# Repousse le joueur dans la direction configurée sur la zone la plus proche
	var joueur = get_tree().get_first_node_in_group("Joueur")
	if not joueur: return
	var mouvement = joueur.get_node_or_null("Mouvement")
	if not mouvement or mouvement.est_en_marche: return
	
	_coolldown_detection = true
	
	# Trouve la zone la plus proche du joueur
	var zone_plus_proche: ZoneBlocageData = null
	var distance_min = INF
	for data in etape_actuelle.zones_blocage:
		var centre_zone = global_position + (data.position * 32) + (data.taille * 16)
		var dist = joueur.global_position.distance_to(centre_zone)
		if dist < distance_min:
			distance_min = dist
			zone_plus_proche = data
	if not zone_plus_proche: return
	
	var direction_recul = Vector2.ZERO
	match zone_plus_proche.direction_recul:
		"haut": direction_recul = Vector2(0, -1)
		"bas": direction_recul = Vector2(0, 1)
		"gauche": direction_recul = Vector2(-1, 0)
		"droite": direction_recul = Vector2(1, 0)
		 
	var destination = Vector2(
		round((joueur.global_position.x + round(direction_recul.x) * 32) / 32.0) * 32.0,
		round((joueur.global_position.y + round(direction_recul.y) * 32) / 32.0) * 32.0
	)
	mouvement.est_en_marche = true
	var tween = joueur.create_tween()
	tween.tween_property(joueur, "global_position", destination, 0.15)
	await tween.finished
	mouvement.est_en_marche = false

# ======================================================
# --- GESTION DE LA DETCETION PAR ZONES ---
# ======================================================

func _mettre_a_jour_zones_declenchement():
	for zone in _zones_declenchement_actives:
		if is_instance_valid(zone):
			zone.queue_free()
	_zones_declenchement_actives.clear()
	
	if not etape_actuelle or etape_actuelle.zones_declenchement.is_empty(): return
	
	for data in etape_actuelle.zones_declenchement:
		if not data: continue
		var area = Area2D.new()
		var shape = CollisionShape2D.new()
		var rect = RectangleShape2D.new()
		var taille_en_pixels = data.taille_cases * TAILLE_CASE
		rect.size = taille_en_pixels
		shape.shape = rect
		shape.position = taille_en_pixels / 2.0
		area.add_child(shape)
		# Position depuis le coin supérieur gauche + demi-taille pour centrer
		area.position = data.position_pixels
		area.collision_layer = 0
		area.collision_mask = 1
		area.body_entered.connect(_on_joueur_marche_sur_zone)
		add_child(area)
		area.global_position = data.position_pixels
		_zones_declenchement_actives.append(area)
		#print("area.transform : ", area.transform)
		await get_tree().process_frame
		if is_instance_valid(area):
			print("📍 [DEBUG TRIGGER] Objet : ", name, " | Position relative : ", area.position, " | Position GLOBALE finale : ", area.global_position)

func _on_joueur_marche_sur_zone(body: Node2D):
	print("👣 [TRIGGER] Contact détecté avec le nœud : ", body.name, " (Groupes : ", body.get_groups(), ")")
	if not body.is_in_group("Joueur"): return
	if est_en_dialogue or _action_en_cours or etat_actuel == State.DIALOGUE: return
	_bloquer_joueur(true)
	var mouvement = body.get_node_or_null("Mouvement")
	if mouvement and "est_en_marche" in mouvement:
		if mouvement.est_en_marche and mouvement.has_signal("tween_termine"):
			await mouvement.tween_termine
	print("🚀 [TRIGGER] Lancement de l'interaction !")
	interagir(true)

# ======================================================
# --- MODIFICATION D'ÉTAT ---
# ======================================================

func _action_modifier_etat():
	if etape_actuelle.cle_etat_a_modifier == "": return
	Global.set_etat(etape_actuelle.cle_etat_a_modifier, etape_actuelle.valeur_etat)

# ======================================================
# --- DÉCLENCHEMANT DE CINÉMATIQUE ---
# ======================================================

func _action_declencher_cinematique(script_cinematique):
	if not script_cinematique: return
	var cinema = get_tree().root.find_child("CinematiqueManager", true, false)
	if not cinema: return
	await cinema.jouer(script_cinematique)

# ======================================================
# --- COMBAT ---
# ======================================================

func terminer_combat(victoire: bool):
	if victoire and etape_actuelle:
		MessageManagerUI.instance.play_text(str(fiche.nom), " : ", etape_actuelle.message_victoire_perso)
		await get_tree().create_timer(2.0).timeout
		MessageManagerUI.instance.play_text("Système", " : ", "Vous gagnez " + str(etape_actuelle.argent_recompense) + " $.")
		peut_combattre = false
		lancer_timer_custom("RECOMBATTRE", etape_actuelle.delai_recombattre_secondes)
		timers_actifs["RECOMBATTRE"].timeout.connect(func(): peut_combattre = true)
	else:
		MessageManagerUI.instance.play_text("Système", " : ", "Defaite... retour au centre Pokémon")
	quitter_dialogue()

# ======================================================
# --- FIN DE DIALOGUE ET RETOUR A LA PLACE
# ======================================================

func quitter_dialogue():
	_bloquer_joueur(false)
	est_en_dialogue = false
	_maj_animation("idle")
	etat_actuel = State.IDLE
	_coolldown_detection = true
	_bouton_a_relache = false
	
	# Garde _en_attente_condition si la condition est INTERACTION
	var cond = etape_actuelle.condition_pour_suivant if etape_actuelle else null
	if not cond or cond.type_condition != "INTERACTION":
		_en_attente_condition = false
	
	if manager_ui:
		manager_ui.fermer_fenetre()
		
	# Gère le retour à la position initiale selon le mode configuré
	if etape_actuelle and etape_actuelle.mode_retour == "RETOUR_IMMEDIAT":
		if global_position.distance_to(position_initiale) > 5:
			marcher_vers(position_initiale)
			_orienter_vers_string(direction_initiale)
			_est_a_sa_place = false
		else:
			_est_a_sa_place = true
			_orienter_vers_string(direction_initiale)
	elif etape_actuelle and etape_actuelle.mode_retour == "RETOUR_HORS_CHAMP":
		etat_actuel = State.RETURNING
		while get_viewport().get_visible_rect().has_point(get_global_transform_with_canvas().origin):
			await get_tree().create_timer(1.0).timeout
		marcher_vers(position_initiale)
		_orienter_vers_string(direction_initiale)
	#print(chemin_arbre)
	# Si dernière étape sans condition -> repart e l'étape 0 à la prochaine interaction
	if etape_actuelle and not etape_actuelle.etape_suivante and not cond:
		chemin_arbre = "0"
		categorie_actuelle = "dialogue_debut"
	_actualiser_etape_par_index()
	_mettre_a_jour_zones_declenchement()
	await get_tree().create_timer(0.5).timeout
	_coolldown_detection = false
	_attendre_retour_et_degagement()
	sauvegarder_etat_pnj()
	SoundManager.reprendre_bgm()
	#print(chemin_arbre)

func _attendre_retour_et_degagement():
	# Etape 1 : attend que le PNJ soit revenu à sa position initiale
	if not _est_a_sa_place:
		while not _est_a_sa_place:
			await get_tree().create_timer(0.1).timeout
	# Etape 2 : attend que le joueur se dégage du raycast
	raycast.enabled = true
	
	while raycast.is_colliding():
		var objet = raycast.get_collider()
		if objet and objet.is_in_group("Joueur"):
			await get_tree().create_timer(0.1).timeout
		else:
			break
	_coolldown_detection = false
	etat_actuel = State.IDLE

# ======================================================
# --- UTILITAIRES ---
# ======================================================

func configurer_vision(direction):
	# Oriente le RayCast selon la direction du pnj
	if etape_actuelle:
		distance_vision = etape_actuelle.distance_vision
	match direction:
		"bas": raycast.target_position = Vector2(0, distance_vision * 32)
		"haut": raycast.target_position = Vector2(0, -distance_vision * 32)
		"gauche": raycast.target_position = Vector2(-distance_vision * 32, 0)
		"droite": raycast.target_position = Vector2(distance_vision * 32, 0)
		
func _maj_animation(prefixe: String):
	sprite.play(prefixe + "_" + etape_actuelle.direction if etape_actuelle else direction_initiale)

func sauvegarder_etat_pnj():
	if not fiche.sauvegarde_active: return
	if not Global.personnage_actif or not fiche: return
	var nom_map = get_tree().current_scene.name
	var nom_unique_pnj = name
	if not Global.save_pnjs.has(nom_map):
		Global.save_pnjs[nom_map] = {}
	var dir_str = etape_actuelle.direction
	if sprite and sprite.animation:
		if "gauche" in sprite.animation: dir_str = "gauche"
		elif "droite" in sprite.animation: dir_str = "droite"
		elif "haut" in sprite.animation: dir_str = "haut"
		elif "bas" in sprite.animation: dir_str = "bas"
	var donnees_pnj = {
		"pos_x": global_position.x,
		"pos_y": global_position.y,
		"pos_init_x": position_initiale.x,
		"pos_init_y": position_initiale.y,
		"chemin_arbre": chemin_arbre,
		"categorie_actuelle": categorie_actuelle,
		"direction": dir_str,
		"_est_a_sa_place": _est_a_sa_place,
		"peut_combattre": peut_combattre,
		"visible": visible
	}
	Global.save_pnjs[nom_map][nom_unique_pnj] = donnees_pnj
	SaveManager.sauvegarder()
	#print("💾 [Save] État de ", nom_unique_pnj, " sauvegardé localement et synchronisé.")

func charger_etat_pnj():
	if not fiche.sauvegarde_active: return
	if not Global.personnage_actif or not fiche: return
	
	var nom_map = get_tree().current_scene.name
	var nom_unique_pnj = name
	
	if Global.save_pnjs.has(nom_map) and Global.save_pnjs[nom_map].has(nom_unique_pnj):
		var data = Global.save_pnjs[nom_map][nom_unique_pnj]
		global_position = Vector2(data["pos_x"], data["pos_y"])
		position_initiale = Vector2(data["pos_init_x"], data["pos_init_y"])
		categorie_actuelle = data["categorie_actuelle"]
		if data.has("chemin_arbre"):
			chemin_arbre = data["chemin_arbre"]
		elif data.has("index_actuel"):
			chemin_arbre = str(int(data["index_actuel"]))
		_actualiser_etape_par_index()
		_est_a_sa_place = data["_est_a_sa_place"]
		peut_combattre = data["peut_combattre"]
		var dir_str = data["direction"]
		_orienter_vers_string(dir_str)
		if raycast:
			var dir_map = {"haut": Vector2(0,-1), "bas": Vector2(0,1), "gauche": Vector2(-1,0), "droite": Vector2(1,0)}
			if dir_str in dir_map:
				raycast.target_position = dir_map[dir_str] * (distance_vision * 32.0)
		if data.has("visible"):
			if data["visible"] == true:
				apparaitre()
			else:
				disparaitre()
		#print("🔄 [Load] État de ", nom_unique_pnj, " restauré avec succès dans le noir.")

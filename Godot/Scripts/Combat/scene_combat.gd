extends TextureRect
class_name SceneCombat

@onready var exp_progress_bar: TextureProgressBar = $PanelInfosCombatJoueur/ExpProgressBar
@onready var pv_progress_bar_joueur: TextureProgressBar = $PanelInfosCombatJoueur/PVProgressBarJoueur
@onready var label_nom_poke_joueur: Label = $PanelInfosCombatJoueur/LabelNomPokeJoueur
@onready var label_niveau_joueur: Label = $PanelInfosCombatJoueur/LabelNiveauJoueur
@onready var icone_genre_joueur: TextureRect = $PanelInfosCombatJoueur/IconeGenreJoueur
@onready var label_pv_joueur: Label = $PanelInfosCombatJoueur/LabelPVJoueur
@onready var poke_back: TextureRect = $PanelInfosCombatJoueur/PokeBack
@onready var ball_joueur_1: TextureRect = $PanelInfosCombatJoueur/BallsEquipeJoueur/BallJoueur1
@onready var ball_joueur_2: TextureRect = $PanelInfosCombatJoueur/BallsEquipeJoueur/BallJoueur2
@onready var ball_joueur_3: TextureRect = $PanelInfosCombatJoueur/BallsEquipeJoueur/BallJoueur3
@onready var ball_joueur_4: TextureRect = $PanelInfosCombatJoueur/BallsEquipeJoueur/BallJoueur4
@onready var ball_joueur_5: TextureRect = $PanelInfosCombatJoueur/BallsEquipeJoueur/BallJoueur5
@onready var ball_joueur_6: TextureRect = $PanelInfosCombatJoueur/BallsEquipeJoueur/BallJoueur6

@onready var pv_progress_bar_adversaire: TextureProgressBar = $PanelInfosCombatAdversaire/PVProgressBarAdversaire
@onready var label_nom_poke_adverse: Label = $PanelInfosCombatAdversaire/LabelNomPokeAdverse
@onready var label_niveau_poke_adverse: Label = $PanelInfosCombatAdversaire/LabelNiveauPokeAdverse
@onready var icone_genre_poke_adverse: TextureRect = $PanelInfosCombatAdversaire/IconeGenrePokeAdverse
@onready var poke_front: TextureRect = $PanelInfosCombatAdversaire/PokeFront
@onready var ball_adverse_1: TextureRect = $PanelInfosCombatAdversaire/BallsAdverses/BallAdverse1
@onready var ball_adverse_2: TextureRect = $PanelInfosCombatAdversaire/BallsAdverses/BallAdverse2
@onready var ball_adverse_3: TextureRect = $PanelInfosCombatAdversaire/BallsAdverses/BallAdverse3
@onready var ball_adverse_4: TextureRect = $PanelInfosCombatAdversaire/BallsAdverses/BallAdverse4
@onready var ball_adverse_5: TextureRect = $PanelInfosCombatAdversaire/BallsAdverses/BallAdverse5
@onready var ball_adverse_6: TextureRect = $PanelInfosCombatAdversaire/BallsAdverses/BallAdverse6

@onready var actions: Panel = $Actions
@onready var attaque: Button = $Actions/Attaque
@onready var sac: Button = $Actions/Sac
@onready var pokemon: Button = $Actions/Pokemon
@onready var fuite: Button = $Actions/Fuite

@onready var attaques: Panel = $Attaques
@onready var bouton_attaque_1: Button = $Attaques/BoutonAttaque1
@onready var bouton_attaque_2: Button = $Attaques/BoutonAttaque2
@onready var bouton_attaque_3: Button = $Attaques/BoutonAttaque3
@onready var bouton_attaque_4: Button = $Attaques/BoutonAttaque4
@onready var label_attaque_1: Label = $Attaques/LabelAttaque1
@onready var label_attaque_2: Label = $Attaques/LabelAttaque2
@onready var label_attaque_3: Label = $Attaques/LabelAttaque3
@onready var label_attaque_4: Label = $Attaques/LabelAttaque4
@onready var cadre_pp_1: TextureRect = $Attaques/CadrePP1
@onready var cadre_pp_2: TextureRect = $Attaques/CadrePP2
@onready var cadre_pp_3: TextureRect = $Attaques/CadrePP3
@onready var cadre_pp_4: TextureRect = $Attaques/CadrePP4
@onready var label_pp_1: Label = $Attaques/LabelPP1
@onready var label_pp_2: Label = $Attaques/LabelPP2
@onready var label_pp_3: Label = $Attaques/LabelPP3
@onready var label_pp_4: Label = $Attaques/LabelPP4
@onready var bouton_retour: Button = $Attaques/BoutonRetour

@onready var panel_barre: Panel = $PanelBarre
@onready var texte_barre: RichTextLabel = $PanelBarre/TexteBarre

@onready var interface_equipe: InterfaceEquipeCombat = $InterfaceEquipeCombat
@onready var interface_inventaire: InterfaceInventaire = $InterfaceInventaire

var joueur: Personnage = Global.personnage_actif
var equipe_joueur = Global.equipe_objets
var poke_joueur: PokemonInstance = Global.equipe_objets[0]

var equipe_adverse: Array[PokemonInstance] = []
var poke_adverse: PokemonInstance = equipe_adverse[0] if equipe_adverse != [] else null

var action_en_cours: BattleManager.BattleAction

@export var cadre_pp_rouge: Texture2D
@export var cadre_pp_jaune: Texture2D
@export var cadre_pp_vert: Texture2D

@export var ball_null: Texture2D
@export var ball_normal: Texture2D

@export var barre_hp_rouge: Texture2D
@export var barre_hp_jaune: Texture2D
@export var barre_hp_verte: Texture2D

@export var gender_female: Texture2D
@export var gender_male: Texture2D
@export var gender_none: Texture2D

static var instance: SceneCombat

signal message_ferme

func _init() -> void:
	instance = self

func _ready() -> void:
	interface_equipe.visible = false
	_reset()
	_preparer_combat_sauvage()
	_mettre_a_jour_equipes()
	mettre_a_jour_infos_joueur()
	mettre_a_jour_infos_adversaire()
	attaque.pressed.connect(afficher_attaques)
	fuite.pressed.connect(_valider_choix_fuite)
	pokemon.pressed.connect(afficher_pokemons)
	bouton_attaque_1.pressed.connect(func(): _valider_choix_capacite(0))
	bouton_attaque_2.pressed.connect(func(): _valider_choix_capacite(1))
	bouton_attaque_3.pressed.connect(func(): _valider_choix_capacite(2))
	bouton_attaque_4.pressed.connect(func(): _valider_choix_capacite(3))
	bouton_retour.pressed.connect(retour)
	_initialiser_combat_global()

func _preparer_combat_sauvage():
	if Global.has_method("get_donnees_combat_sauvage"):
		var donnees = Global.get_donnees_combat_sauvage()
		if not donnees.is_empty():
			var espece: PokemonEspece = donnees["espece"]
			var niveau: int = donnees["niveau"]
			var manager = PokemonManager.new()
			var poke_sauvage = manager.generer_pokemon(espece, niveau)
			equipe_adverse = [poke_sauvage]
			poke_adverse = poke_sauvage

func _reset():
	label_attaque_1.text = ""
	label_attaque_2.text = ""
	label_attaque_3.text = ""
	label_attaque_4.text = ""
	cadre_pp_1.texture = cadre_pp_vert
	cadre_pp_2.texture = cadre_pp_vert
	cadre_pp_3.texture = cadre_pp_vert
	cadre_pp_4.texture = cadre_pp_vert
	label_pp_1.text = ""
	label_pp_2.text = ""
	label_pp_3.text = ""
	label_pp_4.text = ""
	ball_joueur_1.texture = ball_null
	ball_joueur_2.texture = ball_null
	ball_joueur_3.texture = ball_null
	ball_joueur_4.texture = ball_null
	ball_joueur_5.texture = ball_null
	ball_joueur_6.texture = ball_null
	ball_adverse_1.texture = ball_null
	ball_adverse_2.texture = ball_null
	ball_adverse_3.texture = ball_null
	ball_adverse_4.texture = ball_null
	ball_adverse_5.texture = ball_null
	ball_adverse_6.texture = ball_null

func _initialiser_combat_global():
	if equipe_adverse.is_empty():
		print("⚠️ [COMBAT] Aucun ennemi en mémoire, génération d'un Rattata par défaut pour test.")
		pass
	BattleManager.camp_joueur = equipe_joueur
	BattleManager.camp_ennemi = equipe_adverse
	if not equipe_joueur.is_empty(): equipe_joueur[0].est_sur_le_terrain = true
	if not equipe_adverse.is_empty(): equipe_adverse[0].est_sur_le_terrain = true
	_lancer_prochain_tour()

func _lancer_prochain_tour():
	actions.visible = true
	attaques.visible = false
	mettre_a_jour_infos_joueur()
	mettre_a_jour_infos_adversaire()

func mettre_a_jour_infos_adversaire():
	if not poke_adverse or poke_adverse == null: return
	var ratio_pv_adversaire = float(poke_adverse.pv_actuels) / float(poke_adverse.stats_max["pv"])
	if ratio_pv_adversaire > 0.5: pv_progress_bar_adversaire.texture_progress = barre_hp_verte
	elif ratio_pv_adversaire > 0.2: pv_progress_bar_adversaire.texture_progress = barre_hp_jaune
	else: pv_progress_bar_adversaire.texture_progress = barre_hp_rouge
	pv_progress_bar_adversaire.value = ratio_pv_adversaire * 100
	label_nom_poke_adverse.text = poke_adverse.nom
	label_niveau_poke_adverse.text = str(poke_adverse.niveau)
	if poke_adverse.genre == PokemonInstance.Genre.ASEXUE:
		icone_genre_poke_adverse.texture = gender_none
	elif poke_adverse.genre == PokemonInstance.Genre.MALE:
		icone_genre_poke_adverse.texture = gender_male
	else:
		icone_genre_poke_adverse.texture = gender_female
	poke_front.texture = poke_adverse.espece.get_pokefront(poke_adverse.est_shiny)

func mettre_a_jour_pv_adverses():
	if not poke_adverse or poke_adverse == null: return
	var pourcentage_adversaire_actuel = pv_progress_bar_adversaire.value
	var pourcentage_pv_adversaire = float(poke_adverse.pv_actuels) / float(poke_adverse.stats_max["pv"]) * 100
	var duree_animation = 1.0
	var tween = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween.tween_method(
		func(valeur_actuelle_pct: float):
			pv_progress_bar_adversaire.value = valeur_actuelle_pct
			if valeur_actuelle_pct <= 20.0:
				pv_progress_bar_adversaire.texture_progress = barre_hp_rouge
			elif valeur_actuelle_pct <= 50.0:
				pv_progress_bar_adversaire.texture_progress = barre_hp_jaune
			else:
				pv_progress_bar_adversaire.texture_progress = barre_hp_verte,
		pourcentage_adversaire_actuel,
		pourcentage_pv_adversaire,
		duree_animation
	)
	await tween.finished

func _mettre_a_jour_equipes():
	var nombre_poke_equipe_joueur: int = equipe_joueur.size()
	if nombre_poke_equipe_joueur > 0: ball_joueur_1.texture = poke_joueur.espece.get_icone(poke_joueur.genre, poke_joueur.est_shiny)
	if nombre_poke_equipe_joueur > 1: ball_joueur_2.texture = ball_normal
	if nombre_poke_equipe_joueur > 2: ball_joueur_3.texture = ball_normal
	if nombre_poke_equipe_joueur > 3: ball_joueur_4.texture = ball_normal
	if nombre_poke_equipe_joueur > 4: ball_joueur_5.texture = ball_normal
	if nombre_poke_equipe_joueur > 5: ball_joueur_6.texture = ball_normal
	if equipe_adverse != []:
		var nombre_poke_equipe_adverse: int = equipe_adverse.size()
		if nombre_poke_equipe_adverse > 0: ball_adverse_1.texture = poke_joueur.espece.get_icone(poke_joueur.genre, poke_joueur.est_shiny)
		if nombre_poke_equipe_adverse > 1: ball_adverse_2.texture = ball_normal
		if nombre_poke_equipe_adverse > 2: ball_adverse_3.texture = ball_normal
		if nombre_poke_equipe_adverse > 3: ball_adverse_4.texture = ball_normal
		if nombre_poke_equipe_adverse > 4: ball_adverse_5.texture = ball_normal
		if nombre_poke_equipe_adverse > 5: ball_adverse_6.texture = ball_normal

func mettre_a_jour_infos_joueur():
	if not poke_joueur: return
	var ratio = float(poke_joueur.pv_actuels) / float(poke_joueur.stats_max["pv"])
	if ratio > 0.5: pv_progress_bar_joueur.texture_progress = barre_hp_verte
	elif ratio > 0.2: pv_progress_bar_joueur.texture_progress = barre_hp_jaune
	else: pv_progress_bar_joueur.texture_progress = barre_hp_rouge
	pv_progress_bar_joueur.value = ratio * 100
	label_pv_joueur.text = str(poke_joueur.pv_actuels) + "/" + str(int(poke_joueur.stats_max["pv"]))
	var exp_manquante = poke_joueur.get_xp_manquante()
	var exp_gagnee = poke_joueur.xp_actuelle - poke_joueur.espece.get_xp_necessaire_pour_niveau(poke_joueur.niveau)
	var ratio_exp = float(exp_gagnee) / float(exp_manquante)
	exp_progress_bar.value = ratio_exp * 100
	label_nom_poke_joueur.text = poke_joueur.nom
	label_niveau_joueur.text = str(poke_joueur.niveau)
	if poke_joueur.genre == PokemonInstance.Genre.ASEXUE:
		icone_genre_joueur.texture = gender_none
	elif poke_joueur.genre == PokemonInstance.Genre.MALE:
		icone_genre_joueur.texture = gender_male
	else:
		icone_genre_joueur.texture = gender_female
	poke_back.texture = poke_joueur.espece.get_pokeback(poke_joueur.est_shiny)

func mettre_a_jour_pv_joueur():
	if not poke_joueur or poke_joueur == null: return
	var pourcentage_joueur_actuel = pv_progress_bar_joueur.value
	var pourcentage_pv_joueur = float(poke_joueur.pv_actuels) / float(poke_joueur.stats_max["pv"]) * 100
	var duree_animation = 1.0
	var tween = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween.tween_method(
		func(valeur_actuelle_pct: float):
			pv_progress_bar_joueur.value = valeur_actuelle_pct
			if valeur_actuelle_pct <= 20.0:
				pv_progress_bar_joueur.texture_progress = barre_hp_rouge
			elif valeur_actuelle_pct <= 50.0:
				pv_progress_bar_joueur.texture_progress = barre_hp_jaune
			else:
				pv_progress_bar_joueur.texture_progress = barre_hp_verte
			var pv_calcules = int((valeur_actuelle_pct / 100.0) * poke_joueur.stats_max["pv"])
			pv_calcules = clampi(pv_calcules, 0,  poke_joueur.stats_max["pv"])
			label_pv_joueur.text = str(pv_calcules) + "/" + str(int(poke_joueur.stats_max["pv"])),
		pourcentage_joueur_actuel,
		pourcentage_pv_joueur,
		duree_animation
	)
	await tween.finished

func afficher_attaques():
	var nombres_attaques = poke_joueur.capacites.size()
	var attaques_poke = poke_joueur.capacites
	if nombres_attaques > 0:
		var attaque_poke_1: CapaciteData = load(attaques_poke[0]["data"])
		label_attaque_1.text = attaque_poke_1.nom
		var pp_attaque_poke_1: int = attaques_poke[0]["pp"]
		var pp_max_attaque_poke_1: int = attaques_poke[0]["pp_max"]
		var ratio = float(pp_attaque_poke_1) / float(pp_max_attaque_poke_1)
		if ratio > 0.5: cadre_pp_1.texture = cadre_pp_vert
		elif ratio > 0.2: cadre_pp_1.texture = cadre_pp_jaune
		else: cadre_pp_1.texture = cadre_pp_rouge
		label_pp_1.text = str(pp_attaque_poke_1) + "/" + str(pp_max_attaque_poke_1)
	if nombres_attaques > 1:
		var attaque_poke_2: CapaciteData = load(attaques_poke[1]["data"])
		label_attaque_2.text = attaque_poke_2.nom
		var pp_attaque_poke_2: int = attaques_poke[1]["pp"]
		var pp_max_attaque_poke_2: int = attaques_poke[1]["pp_max"]
		var ratio = float(pp_attaque_poke_2) / float(pp_max_attaque_poke_2)
		if ratio > 0.5: cadre_pp_2.texture = cadre_pp_vert
		elif ratio > 0.2: cadre_pp_2.texture = cadre_pp_jaune
		else: cadre_pp_2.texture = cadre_pp_rouge
		label_pp_2.text = str(pp_attaque_poke_2) + "/" + str(pp_max_attaque_poke_2)
	if nombres_attaques > 2:
		var attaque_poke_3: CapaciteData = load(attaques_poke[2]["data"])
		label_attaque_3.text = attaque_poke_3.nom
		var pp_attaque_poke_3: int = attaques_poke[2]["pp"]
		var pp_max_attaque_poke_3: int = attaques_poke[2]["pp_max"]
		var ratio = float(pp_attaque_poke_3) / float(pp_max_attaque_poke_3)
		if ratio > 0.5: cadre_pp_3.texture = cadre_pp_vert
		elif ratio > 0.2: cadre_pp_3.texture = cadre_pp_jaune
		else: cadre_pp_3.texture = cadre_pp_rouge
		label_pp_3.text = str(pp_attaque_poke_3) + "/" + str(pp_max_attaque_poke_3)
	if nombres_attaques > 3:
		var attaque_poke_4: CapaciteData = load(attaques_poke[3]["data"])
		label_attaque_4.text = attaque_poke_4.nom
		var pp_attaque_poke_4: int = attaques_poke[3]["pp"]
		var pp_max_attaque_poke_4: int = attaques_poke[3]["pp_max"]
		var ratio = float(pp_attaque_poke_4) / float(pp_max_attaque_poke_4)
		if ratio > 0.5: cadre_pp_4.texture = cadre_pp_vert
		elif ratio > 0.2: cadre_pp_4.texture = cadre_pp_jaune
		else: cadre_pp_4.texture = cadre_pp_rouge
		label_pp_4.text = str(pp_attaque_poke_4) + "/" + str(pp_max_attaque_poke_4)
	actions.visible = false
	attaques.visible = true

func retour():
	attaques.visible = false
	actions.visible = true

func _valider_choix_fuite():
	var action_joueur = BattleManager.BattleAction.new()
	action_joueur.lanceur = poke_joueur
	action_joueur.type_action = "FUITE"
	_executer_tour_avec_ia(action_joueur)

func afficher_pokemons():
	interface_equipe.ouvrir()
	interface_equipe.state = interface_equipe.State.BATTLE
	await InterfaceEquipeCombat.instance.poke_choisi
	interface_equipe.visible = false
	var action_joueur = BattleManager.BattleAction.new()
	action_joueur.lanceur = poke_joueur
	action_joueur.type_action = "SWITCH"
	action_joueur.ressource = equipe_joueur[Global.id_poke_choisi]
	_executer_tour_avec_ia(action_joueur)

func afficher_sac():
	interface_inventaire.state = interface_inventaire.State.BATTLE
	interface_inventaire.ouvrir()

func _valider_choix_pokemon(i: int):
	interface_equipe.visible = false
	var action_joueur = BattleManager.BattleAction.new()
	action_joueur.lanceur = poke_joueur
	action_joueur.type_action = "SWITCH"
	action_joueur.ressource = equipe_joueur[i]
	_executer_tour_avec_ia(action_joueur)

func _valider_choix_capacite(index: int):
	if index >= poke_joueur.capacites.size(): return
	var capa_dict = poke_joueur.capacites[index]
	var capacite_choisie: CapaciteData = load(capa_dict["data"])
	if capa_dict["pp"] <= 0:
		await afficher_message_combat("Plus de PP !")
		return
	var action_joueur = BattleManager.BattleAction.new()
	action_joueur.lanceur = poke_joueur
	action_joueur.type_action = "ATTAQUE"
	action_joueur.ressource = capacite_choisie
	if not BattleManager.camp_ennemi.is_empty():
		action_joueur.cible_principale = poke_adverse
	_executer_tour_avec_ia(action_joueur)

func _valider_choix_objet(objet: ItemData, cible: PokemonInstance = null):
	var action_joueur = BattleManager.BattleAction.new()
	action_joueur.lanceur = poke_joueur
	action_joueur.type_action = "OBJET"
	action_joueur.ressource = objet
	action_joueur.cible_principale = cible
	_executer_tour_avec_ia(action_joueur)

func _executer_tour_avec_ia(acton_joueur: BattleManager.BattleAction):
	actions.visible = false
	attaques.visible = false
	var actions_du_tour: Array[BattleManager.BattleAction] = [acton_joueur]
	if not BattleManager.camp_ennemi.is_empty():
		var ennemi_actif = BattleManager.camp_ennemi[0]
		if not ennemi_actif.est_ko:
			var action_ia = BattleAI.choisir_action_ennemie(ennemi_actif, poke_joueur)
			actions_du_tour.append(action_ia)
	await BattleManager.lancer_le_tour(actions_du_tour)
	mettre_a_jour_infos_joueur()
	mettre_a_jour_infos_adversaire()
	if BattleManager.etat_actuel == BattleManager.BattleState.END:
		return
	_lancer_prochain_tour()

func afficher_message_combat(texte: String):
	panel_barre.visible = true
	texte_barre.text = texte
	await get_tree().create_timer(0.2).timeout
	await self.message_ferme
	panel_barre.visible = false

func _input(event: InputEvent) -> void:
	if panel_barre and panel_barre.visible:
		if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			emit_signal("message_ferme")
		elif event is InputEventKey and event.pressed and (event.keycode == KEY_SPACE or event.keycode == KEY_ENTER):
			emit_signal("message_ferme")
		elif event.is_action_pressed("bouton_a"):
			emit_signal("message_ferme")
		elif event is InputEventScreenTouch and event.pressed:
			emit_signal("message_ferme")

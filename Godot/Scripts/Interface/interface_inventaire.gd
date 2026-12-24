extends CanvasLayer
class_name InterfaceInventaire

static var instance: InterfaceInventaire

var item_row_scene = preload("res://Scenes/button_objet.tscn")
var btn_util_scene = preload("res://Scenes/Interfaces/Boutons/bouton_utiliser.tscn")
var type_actuel_filtre: String = "Objets"
var toutes_les_poches: Array[String] = []

@onready var h_box_container: HBoxContainer = $HBoxContainer
@onready var bouton_objets: Button = $HBoxContainer/BoutonObjets
@onready var bouton_soins: Button = $HBoxContainer/BoutonSoins
@onready var bouton_objets_combat: Button = $HBoxContainer/BoutonObjetsCombat
@onready var bouton_objets_rares: Button = $HBoxContainer/BoutonObjetsRares
@onready var bouton_balls: Button = $HBoxContainer/BoutonBalls
@onready var bouton_ct_cs: Button = $HBoxContainer/"BoutonCT&CS"
@onready var bouton_baies: Button = $HBoxContainer/BoutonBaies
@onready var bouton_lettres: Button = $HBoxContainer/BoutonLettres

@onready var bouton_fermer: Button = $BoutonFermer

@onready var conteneur_liste: VBoxContainer = $ScrollContainer/ListeObjets
@onready var label_nom: Label = $ZoneDescription/LabelNom
@onready var texture_rect_icone: TextureRect = $ZoneDescription/TextureRectIcone
@onready var rich_text_label_description: RichTextLabel = $ZoneDescription/RichTextLabelDescription
@onready var label_quantite: Label = $ZoneDescription/LabelQuantite
@onready var h_box_container_description: HBoxContainer = $ZoneDescription/HBoxContainerDescription

@onready var bouton_utiliser: Button = null
@onready var bouton_donner: Button = null

const POCHES = ["Objets", "Médicaments", "Objets de Combat", "Objets Rares", "Balls", "CT & CS", "Baies", "Lettres"]

const NOMS_BOUTONS_POCHES = {
	"Objets": "Objets",
	"Médicaments": "Soins",
	"Objets de Combat": "Objets de combat",
	"Objets Rares": "Objets Rares",
	"Balls": "Balls",
	"CT & CS": "CT & CS",
	"Baies": "Baies",
	"Lettres": "Lettres"
}

enum State {OVERWORLD, BATTLE}

var state = State.OVERWORLD

func _ready() -> void:
	visible = false
	await _reset()
	afficher_poches_inventaires(type_actuel_filtre)
	bouton_fermer.pressed.connect(fermer)

func _init() -> void:
	instance = self

func ouvrir():
	await _reset()
	visible = true
	afficher_poches_inventaires(type_actuel_filtre)

func fermer():
	visible = false

func _reset():
	for enfant in h_box_container.get_children():
		enfant.queue_free()
	bouton_objets = null
	bouton_soins = null
	bouton_objets_combat = null
	bouton_objets_rares = null
	bouton_balls = null
	bouton_ct_cs = null
	bouton_baies = null
	bouton_lettres = null
	toutes_les_poches = []
	var i: int = -1
	for poche in POCHES:
		i += 1
		for chemin_objet in Global.personnage_actif.inventaire.keys():
			var data_objet = load(chemin_objet) as ItemData
			if not data_objet is ItemData:
				print("Datat objet n'est pâs ItemData : ", data_objet)
				continue
			if data_objet.poche == poche:
				if data_objet.utilisable_en_combat == true or state == State.OVERWORLD:
					var bouton_poche: Button = Button.new()
					var style = StyleBoxFlat.new()
					style.bg_color = Color(0, 0, 0, 255)
					bouton_poche.add_theme_stylebox_override("normal", style)
					bouton_poche.size_flags_horizontal = Control.SIZE_EXPAND_FILL
					var label = Label.new()
					label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
					label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
					label.resize_font_to_fit = true
					label.set_anchors_preset(Control.LayoutPreset.PRESET_FULL_RECT)
					label.add_theme_font_override("font", load("res://PokemonDS.ttf"))
					label.text = NOMS_BOUTONS_POCHES[poche]
					bouton_poche.add_child(label)
					if i == 0:
						if bouton_objets == null:
							h_box_container.add_child(bouton_poche)
							bouton_objets = bouton_poche
							toutes_les_poches.append(poche)
					elif i == 1:
						if bouton_soins == null:
							h_box_container.add_child(bouton_poche)
							bouton_soins = bouton_poche
							toutes_les_poches.append(poche)
					elif i == 2:
						if bouton_objets_combat == null:
							h_box_container.add_child(bouton_poche)
							bouton_objets_combat = bouton_poche
							toutes_les_poches.append(poche)
					elif i == 3:
						if bouton_objets_rares == null:
							h_box_container.add_child(bouton_poche)
							bouton_objets_rares = bouton_poche
							toutes_les_poches.append(poche)
					elif i == 4:
						if bouton_balls == null:
							h_box_container.add_child(bouton_poche)
							bouton_balls = bouton_poche
							toutes_les_poches.append(poche)
					elif i == 5:
						if bouton_ct_cs == null:
							h_box_container.add_child(bouton_poche)
							bouton_ct_cs = bouton_poche
							toutes_les_poches.append(poche)
					elif i == 6:
						if bouton_baies == null:
							h_box_container.add_child(bouton_poche)
							bouton_baies = bouton_poche
							toutes_les_poches.append(poche)
					elif i == 7:
						if bouton_lettres == null:
							h_box_container.add_child(bouton_poche)
							bouton_lettres = bouton_poche
							toutes_les_poches.append(poche)
					if type_actuel_filtre == "":
						if h_box_container.get_child_count() == 1:
							type_actuel_filtre = poche
					continue
	if bouton_objets != null:
		bouton_objets.pressed.connect(func(): afficher_poches_inventaires("Objets"))
	if bouton_soins != null:
		bouton_soins.pressed.connect(func(): afficher_poches_inventaires("Médicaments"))
	if bouton_objets_combat != null:
		bouton_objets_combat.pressed.connect(func(): afficher_poches_inventaires("Objets de Combat"))
	if bouton_objets_rares != null:
		bouton_objets_rares.pressed.connect(func(): afficher_poches_inventaires("Objets Rares"))
	if bouton_balls != null:
		bouton_balls.pressed.connect(func(): afficher_poches_inventaires("Balls"))
	if bouton_ct_cs != null:
		bouton_ct_cs.pressed.connect(func(): afficher_poches_inventaires("CT & CS"))
	if bouton_baies != null:
		bouton_baies.pressed.connect(func(): afficher_poches_inventaires("Baies"))
	if bouton_lettres != null:
		bouton_lettres.pressed.connect(func(): afficher_poches_inventaires("Lettres"))
	if not type_actuel_filtre in toutes_les_poches:
		type_actuel_filtre = toutes_les_poches[0]

func afficher_poches_inventaires(nom_poche: String):
	type_actuel_filtre = nom_poche
	for enfant in conteneur_liste.get_children():
		enfant.queue_free()
	label_nom.text = "Selectionnez un objet."
	texture_rect_icone.texture = null
	label_quantite.text = ""
	rich_text_label_description.text = ""
	for enfant in h_box_container_description.get_children():
		enfant.queue_free()
	if Global.personnage_actif == null: return
	for chemin_objet in Global.personnage_actif.inventaire.keys():
		var data_objet = load(chemin_objet) as ItemData
		if not data_objet is ItemData:
			print("Datat objet n'est pâs ItemData : ", data_objet)
			continue
		if data_objet.poche == nom_poche:
			var quantite = Global.personnage_actif.inventaire[chemin_objet]
			var nouvelle_ligne = item_row_scene.instantiate() as ItemRow
			conteneur_liste.add_child(nouvelle_ligne)
			if nouvelle_ligne.has_method("configurer"):
				nouvelle_ligne.configurer(data_objet, quantite)
			nouvelle_ligne.objet_selectionne.connect(func(obj): _on_objet_selectionne(obj, quantite))

func _on_objet_selectionne(objet: ItemData, quantite: int):
	if visible == false: return
	label_nom.text = objet.nom
	texture_rect_icone.texture = objet.icone
	label_quantite.text = "x" + str(quantite)
	rich_text_label_description.text = objet.description
	for enfant in h_box_container_description.get_children():
		enfant.queue_free()
	if (objet.utilisable_hors_combat == true and state == State.OVERWORLD) or (objet.utilisable_en_combat == true and state == State.BATTLE):
		var btn = btn_util_scene.instantiate()
		var label: Label = btn.get_child(0)
		label.text = "Utiliser"
		h_box_container_description.add_child(btn)
		bouton_utiliser = btn
		if state == State.OVERWORLD:
			bouton_utiliser.pressed.connect(func(): _on_utiliser_pressed(objet))
		else:
			bouton_utiliser.pressed.connect(func(): valider_objet(objet))
	if objet.peut_etre_tenu == true and state != State.BATTLE:
		var btn = btn_util_scene.instantiate()
		var label: Label = btn.get_child(0)
		label.text = "Donner"
		h_box_container_description.add_child(btn)
		bouton_donner = btn
		bouton_donner.pressed.connect(func(): _on_donner_pressed(objet))

func _on_utiliser_pressed(obj: ItemData):
	if state != State.OVERWORLD: return
	if obj.utilisable_sur_cible_dehors:
		InterfaceEquipeCombat.instance.state = InterfaceEquipeCombat.instance.State.OBJET
		InterfaceEquipeCombat.instance.ouvrir()
		InterfaceEquipeCombat.instance.poke_choisi.connect(func(): obj.utiliser(Global.equipe_objets[Global.id_poke_choisi]))
		InterfaceEquipeCombat.instance.interface_fermee.disconnect(func(): obj.utiliser(Global.equipe_objets[Global.id_poke_choisi]))
	else:
		obj.utiliser()

func valider_objet(objet: ItemData):
	if state != State.BATTLE: return
	if objet.utilisable_sur_cible_combat:
		InterfaceEquipeCombat.instance.state = InterfaceEquipeCombat.instance.State.OBJET
		InterfaceEquipeCombat.instance.ouvrir()
		InterfaceEquipeCombat.instance.poke_choisi.connect(func(): SceneCombat.instance._valider_choix_objet(objet, Global.equipe_objets[Global.id_poke_choisi]))
		InterfaceEquipeCombat.instance.interface_fermee.disconnect(func(): SceneCombat.instance._valider_choix_objet(objet, Global.equipe_objets[Global.id_poke_choisi]))
	else:
		SceneCombat.instance._valider_choix_objet(objet)

func _on_donner_pressed(objet: ItemData):
	if objet.peut_etre_tenu == false: return
	InterfaceEquipeCombat.instance.state = InterfaceEquipeCombat.instance.State.OBJET
	InterfaceEquipeCombat.instance.ouvrir()
	InterfaceEquipeCombat.instance.poke_choisi.connect(func(): donner_valide(objet, Global.equipe_objets[Global.id_poke_choisi]))
	InterfaceEquipeCombat.instance.interface_fermee.disconnect(func(): donner_valide(objet, Global.equipe_objets[Global.id_poke_choisi]))

func donner_valide(objet: ItemData, cible: PokemonInstance):
	if cible.objet_tenu != null:
		Global.ajouter_objet(cible.objet_tenu)
	Global.retirer_objet(objet)
	cible.objet_tenu = objet
	SaveManager.sauvegarder()

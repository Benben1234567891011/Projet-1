extends CanvasLayer
class_name InterfaceInventaire

static var instance: InterfaceInventaire

var item_row_scene = preload("res://Scenes/button_objet.tscn")
var btn_util_scene = preload("res://Scenes/Interfaces/Boutons/bouton_utiliser.tscn")
var type_actuel_filtre: String = "Objets"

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
@onready var h_box_container: HBoxContainer = $ZoneDescription/HBoxContainer

@onready var bouton_utiliser: Button = null
@onready var bouton_donner: Button = null

func _ready() -> void:
	visible = false
	afficher_poches_inventaires(type_actuel_filtre)
	bouton_objets.pressed.connect(func(): afficher_poches_inventaires("Objets"))
	bouton_soins.pressed.connect(func(): afficher_poches_inventaires("Médicaments"))
	bouton_objets_combat.pressed.connect(func(): afficher_poches_inventaires("Objets de Combat"))
	bouton_objets_rares.pressed.connect(func(): afficher_poches_inventaires("Objets Rares"))
	bouton_balls.pressed.connect(func(): afficher_poches_inventaires("Balls"))
	bouton_ct_cs.pressed.connect(func(): afficher_poches_inventaires("CT & CS"))
	bouton_baies.pressed.connect(func(): afficher_poches_inventaires("Baies"))
	bouton_lettres.pressed.connect(func(): afficher_poches_inventaires("Lettres"))
	bouton_fermer.pressed.connect(fermer)

func _init() -> void:
	instance = self

func ouvrir():
	visible = true
	afficher_poches_inventaires(type_actuel_filtre)

func fermer():
	visible = false

func afficher_poches_inventaires(nom_poche: String):
	type_actuel_filtre = nom_poche
	for enfant in conteneur_liste.get_children():
		enfant.queue_free()
	label_nom.text = "Selectionnez un objet."
	texture_rect_icone.texture = null
	label_quantite.text = ""
	rich_text_label_description.text = ""
	for enfant in h_box_container.get_children():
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
	for enfant in h_box_container.get_children():
		enfant.queue_free()
	if objet.utilisable_hors_combat == true:
		var btn = btn_util_scene.instantiate()
		var label: Label = btn.get_child(0)
		label.text = "Utiliser"
		h_box_container.add_child(btn)
		bouton_utiliser = btn
		bouton_utiliser.pressed.connect(func(): _on_utiliser_pressed(objet))
	if objet.peut_etre_tenu == true:
		var btn = btn_util_scene.instantiate()
		var label: Label = btn.get_child(0)
		label.text = "Donner"
		h_box_container.add_child(btn)
		bouton_donner = btn
		bouton_donner.pressed.connect(func(): _on_donner_pressed(objet))

func _on_utiliser_pressed(obj: ItemData):
	var cible: PokemonInstance
	if obj.utilisable_sur_cible_dehors:
		if SlotPokemonCombat.ins
	obj.utiliser()

func _on_donner_pressed(obj: ItemData):
	pass

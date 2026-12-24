extends CanvasLayer
class_name InterfaceInventaireCombat

static var instance: InterfaceInventaireCombat

var item_row_scene = preload("res://Scenes/button_objet.tscn")
var type_actuel_filtre: String = ""

@onready var h_box_container: HBoxContainer = $HBoxContainer

@onready var bouton_objets: Button = null
@onready var bouton_soins: Button = null
@onready var bouton_objets_combat: Button = null
@onready var bouton_objets_rares: Button = null
@onready var bouton_balls: Button = null
@onready var bouton_ct_cs: Button = null
@onready var bouton_baies: Button = null
@onready var bouton_lettres: Button = null

@onready var bouton_fermer: Button = $BoutonFermer

@onready var conteneur_liste: VBoxContainer = $ScrollContainer/ListeObjets
@onready var label_nom: Label = $ZoneDescription/LabelNom
@onready var texture_rect_icone: TextureRect = $ZoneDescription/TextureRectIcone
@onready var rich_text_label_description: RichTextLabel = $ZoneDescription/RichTextLabelDescription
@onready var label_quantite: Label = $ZoneDescription/LabelQuantite
@onready var bouton_utiliser: Button = $ZoneDescription/BoutonUtiliser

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

signal nouveau_objet_choisi

signal interface_fermee

func _ready() -> void:
	visible = false
	await _reset()
	afficher_poches_inventaires(type_actuel_filtre)
	bouton_fermer.pressed.connect(fermer)

func _init() -> void:
	instance = self

func ouvrir():
	_reset()
	visible = true
	afficher_poches_inventaires(type_actuel_filtre)

func fermer():
	visible = false
	interface_fermee.emit()

func _reset():
	for enfant in h_box_container.get_children():
		enfant.queue_free()
	var i: int = -1
	for poche in POCHES:
		i += 1
		for chemin_objet in Global.personnage_actif.inventaire.keys():
			var data_objet = load(chemin_objet) as ItemData
			if not data_objet is ItemData:
				print("Datat objet n'est pâs ItemData : ", data_objet)
				continue
			if data_objet.poche == poche:
				if data_objet.utilisable_en_combat == true:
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
					h_box_container.add_child(bouton_poche)
					if i == 0:
						bouton_objets = bouton_poche
					elif i == 1:
						bouton_soins = bouton_poche
					elif i == 2:
						bouton_objets_combat = bouton_poche
					elif i == 3:
						bouton_objets_rares = bouton_poche
					elif i == 4:
						bouton_balls = bouton_poche
					elif i == 5:
						bouton_ct_cs = bouton_poche
					elif i == 6:
						bouton_baies = bouton_poche
					elif i == 7:
						bouton_lettres = bouton_poche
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

func afficher_poches_inventaires(nom_poche: String):
	type_actuel_filtre = nom_poche
	for enfant in conteneur_liste.get_children():
		enfant.queue_free()
	label_nom.text = "Selectionnez un objet."
	texture_rect_icone.texture = null
	label_quantite.text = ""
	rich_text_label_description.text = ""
	bouton_utiliser.visible = false
	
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
	nouveau_objet_choisi.emit()
	label_nom.text = objet.nom
	texture_rect_icone.texture = objet.icone
	label_quantite.text = "x" + str(quantite)
	rich_text_label_description.text = objet.description
	bouton_utiliser.visible = true
	bouton_utiliser.pressed.connect(func(): valider_objet(objet))
	nouveau_objet_choisi.disconnect(func(): valider_objet(objet))
	interface_fermee.disconnect(func(): valider_objet(objet))

func valider_objet(objet: ItemData):
	if objet.utilisable_sur_cible_combat:
		InterfaceEquipeCombat.instance.state = InterfaceEquipeCombat.instance.State.OBJET
		InterfaceEquipeCombat.instance.ouvrir()
		InterfaceEquipeCombat.instance.poke_choisi.connect(func(): SceneCombat.instance._valider_choix_objet(objet, Global.equipe_objets[Global.id_poke_choisi]))
		InterfaceEquipeCombat.instance.interface_fermee.disconnect(func(): SceneCombat.instance._valider_choix_objet(objet, Global.equipe_objets[Global.id_poke_choisi]))
	else:
		SceneCombat.instance._valider_choix_objet(objet)

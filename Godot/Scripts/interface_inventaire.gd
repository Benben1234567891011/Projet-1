extends CanvasLayer
class_name InterfaceInventaire

static var instance: InterfaceInventaire

var item_row_scene = preload("res://Scenes/button_objet.tscn")
var type_actuel_filtre: int = Objet.TypeObjet.OBJETS

@onready var bouton_objets: Button = $BoutonObjets
@onready var bouton_soins: Button = $BoutonSoins
@onready var bouton_objets_combat: Button = $BoutonObjetsCombat
@onready var bouton_objets_rares: Button = $BoutonObjetsRares
@onready var bouton_balls: Button = $BoutonBalls
@onready var bouton_ct_cs: Button = $"BoutonCT&CS"
@onready var bouton_baies: Button = $BoutonBaies
@onready var bouton_lettres: Button = $BoutonLettres
@onready var bouton_fermer: Button = $BoutonFermer

@onready var conteneur_liste: VBoxContainer = $ScrollContainer/ListeObjets
@onready var label_nom: Label = $ZoneDescription/LabelNom
@onready var texture_rect_icone: TextureRect = $ZoneDescription/TextureRectIcone
@onready var rich_text_label_description: RichTextLabel = $ZoneDescription/RichTextLabelDescription
@onready var label_quantite: Label = $ZoneDescription/LabelQuantite

func _ready() -> void:
	visible = false
	afficher_poches_inventaires(type_actuel_filtre)
	bouton_objets.pressed.connect(func(): afficher_poches_inventaires(Objet.TypeObjet.OBJETS))
	bouton_soins.pressed.connect(func(): afficher_poches_inventaires(Objet.TypeObjet.SOINS))
	bouton_objets_combat.pressed.connect(func(): afficher_poches_inventaires(Objet.TypeObjet.OBJETS_DE_COMBAT))
	bouton_objets_rares.pressed.connect(func(): afficher_poches_inventaires(Objet.TypeObjet.OBJETS_RARES))
	bouton_balls.pressed.connect(func(): afficher_poches_inventaires(Objet.TypeObjet.BALLS))
	bouton_ct_cs.pressed.connect(func(): afficher_poches_inventaires(Objet.TypeObjet.CT_ET_CS))
	bouton_baies.pressed.connect(func(): afficher_poches_inventaires(Objet.TypeObjet.BAIES))
	bouton_lettres.pressed.connect(func(): afficher_poches_inventaires(Objet.TypeObjet.LETTRES))
	bouton_fermer.pressed.connect(fermer)

func _init() -> void:
	instance = self

func ouvrir():
	visible = true
	afficher_poches_inventaires(type_actuel_filtre)

func fermer():
	visible = false

func afficher_poches_inventaires(type_poche: int):
	type_actuel_filtre = type_poche
	for enfant in conteneur_liste.get_children():
		enfant.queue_free()
	label_nom.text = "Selectionnez un objet."
	texture_rect_icone.texture = null
	label_quantite.text = ""
	rich_text_label_description.text = ""
	
	if Global.personnage_actif == null: return
	
	for id_objet in Global.personnage_actif.inventaire.keys():
		var quantite = Global.personnage_actif.inventaire[id_objet]
		var data_objet = ItemDatabase.get_objet(id_objet)
		if data_objet and data_objet.type == type_poche:
			var nouvelle_ligne = item_row_scene.instantiate() as ItemRow
			conteneur_liste.add_child(nouvelle_ligne)
			if nouvelle_ligne.has_method("configurer"):
				nouvelle_ligne.configurer(data_objet, quantite)
			nouvelle_ligne.objet_selectionne.connect(func(obj): _on_objet_selectionne(obj, quantite))

func _on_objet_selectionne(objet: Objet, quantite: int):
	if visible == false: return
	label_nom.text = objet.nom
	texture_rect_icone.texture = objet.icone
	label_quantite.text = "x" + str(quantite)
	rich_text_label_description.text = objet.description

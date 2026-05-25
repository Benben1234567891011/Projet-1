extends Button
class_name ItemRow

signal objet_selectionne(objet: Objet)

var objet: Objet = null
var icone: Texture2D
var quantite: int = 0

@onready var label_nom: Label = $LabelNom
@onready var texture_icone: TextureRect = $TextureRectIcone
@onready var label_quantite: Label = $LabelQuantite

func configurer(obj: Objet, qte: int):
	objet = obj
	quantite = qte
	icone = objet.icone
	
	label_nom.text = objet.nom
	texture_icone.texture = objet.icone
	label_quantite.text = "x" + str(quantite)
	
	pressed.connect(_on_pressed)

func _on_pressed() -> void:
	objet_selectionne.emit(objet)

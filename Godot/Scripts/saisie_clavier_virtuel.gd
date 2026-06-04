extends CanvasLayer
class_name SaisieClavierVirtuel

static var instance: SaisieClavierVirtuel

@onready var label_saisie: Label = $LabelSaisie
@onready var clavier: CanvasLayer = $ClavierVirtuel

var texte_actuel: String = ""
var longueur_max: int = 10
var longueur_min: int = 3

signal texte_saisie_valide(texte: String)

func _ready() -> void:
	instance = self
	visible = false
	clavier.visible = false
	clavier.touche_cliquee.connect(_on_clavier_touche_cliquee)
	_actualiser_affichage()

func ouvrir():
	visible = true
	clavier.visible = true

func fermer():
	visible = false
	clavier.visible = false

func _on_clavier_touche_cliquee(caractere: String) -> void:
	print("_on_clavier_touche_cliquee debut, caractere : ", caractere)
	match caractere:
		"<-":
			if texte_actuel.length() > 0:
				texte_actuel = texte_actuel.left(texte_actuel.length() -1)
		"espace":
			if texte_actuel.length() < longueur_max:
				texte_actuel += " "
		"sch":
			if clavier.est_en_majuscules:
				clavier.est_en_majuscules = false
				clavier.caracteres = clavier.caracteres_min
			else:
				clavier.est_en_majuscules = true
				clavier.caracteres = clavier.caracteres_maj
		"entree":
			if texte_actuel.length() > longueur_min:
				texte_saisie_valide.emit(texte_actuel)
		"ctrl", "alt", "left", "right", "up", "down":
			pass
		_:
			if texte_actuel.length() < longueur_max:
				texte_actuel += caractere
	_actualiser_affichage()

func _actualiser_affichage() -> void:
	var affichage = ""
	for i in range(texte_actuel.length()):
		affichage += texte_actuel[i] + " "
	for i in range(longueur_max - texte_actuel.length()):
		affichage += "_ "
	label_saisie.text = affichage.strip_edges()

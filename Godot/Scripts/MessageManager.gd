extends CanvasLayer
class_name MessageManagerUI

static var instance: MessageManagerUI

@onready var box = $Control/NinePatchRect
@onready var label = $Control/NinePatchRect/RichTextLabel
@onready var choice_container = $Control/NinePatchRect/VBoxContainer

var est_en_train_de_defiler : bool = false
var dialogue_ouvert: bool = false
var _texte_complet: String = ""

signal dialogue_ferme

func _ready():
	instance = self
	box.visible = false
	
func _input(event):
	if not dialogue_ouvert:
		return
	if event.is_action_pressed("bouton_a"):
		if est_en_train_de_defiler:
			forcer_fin_defilement()
			get_viewport().set_input_as_handled()
	
func play_text(nom_pnj: String, separateur: String, message: String):
	if est_en_train_de_defiler:
		while est_en_train_de_defiler:
			await get_tree().create_timer(0.05).timeout
	
	box.visible = true
	dialogue_ouvert = true
	_texte_complet = message
	label.text = nom_pnj + separateur + message
	
	for child in choice_container.get_children():
		child.queue_free()
		
	est_en_train_de_defiler = false
		
func forcer_fin_defilement():
	est_en_train_de_defiler = false
	# Garde la premiere ligne (nom du PNJ) et remplace le reste par le texte complet
	label.text = label.text.split("\n")[0] + _texte_complet
		
func afficher_choix(etape: EtapeDialogue):
	for i in range(etape.choix.size()):
		var bouton = Button.new()
		bouton.text = etape.choix[i]
		bouton.pressed.connect(func(): _on_choix_clique(i, etape))
		choice_container.add_child(bouton)
	choice_container.get_child(0).grab_focus()
		
func _on_choix_clique(index: int, _etape: EtapeDialogue):
	var pnj = get_tree().get_first_node_in_group("PNJ_Actif")
	if pnj:
		pnj.recevoir_reponse(index)

func ouvrir_fenetre():
	box.visible = true
	dialogue_ouvert = true
	self.show()
	
func fermer_fenetre():
	box.visible = false
	dialogue_ouvert = false
	dialogue_ferme.emit()
	self.hide()

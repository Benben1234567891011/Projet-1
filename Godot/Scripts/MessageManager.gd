extends CanvasLayer
class_name MessageManagerUI

static var instance: MessageManagerUI

@onready var box = $Control/NinePatchRect
@onready var label = $Control/NinePatchRect/RichTextLabel

@onready var choice_box = $Control/NinePatchRectChoix
@onready var choice_container = $Control/NinePatchRectChoix/VBoxContainer

signal choix_confirme(index: int)

var est_en_train_de_defiler : bool = false
var dialogue_ouvert: bool = false
var _texte_complet: String = ""

var index_selectionne: int = 0
var index_negatif: int = -1
var total_choix: int = 0

signal dialogue_ferme

func _ready():
	instance = self
	box.visible = false
	choice_box.visible = false

func _input(event):
	if not dialogue_ouvert:
		return
	if event.is_action_pressed("bouton_a"):
		if est_en_train_de_defiler:
			forcer_fin_defilement()
			get_viewport().set_input_as_handled()
		elif total_choix > 0:
			print("🅰️ Touche A détectée ! Validation du choix : ", index_selectionne)
			_valider_et_fermer(index_selectionne)
			get_viewport().set_input_as_handled()
	elif event.is_action_pressed("bouton_b"):
		if index_negatif != -1:
			print("🅱️ Touche B détectée ! Choix négatif forcé : ", index_negatif)
			_valider_et_fermer(index_negatif)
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
		
func afficher_les_choix(liste_choix: Array, idx_negatif: int, pnj_emetteur: Node = null):
	nettoyer_choix()
	index_negatif = idx_negatif
	total_choix = liste_choix.size()
	index_selectionne = 0
	for connexion in choix_confirme.get_connections():
		choix_confirme.disconnect(connexion.callable)
	if pnj_emetteur and pnj_emetteur.has_method("traiter_reponse_choix"):
		choix_confirme.connect(pnj_emetteur.traiter_reponse_choix)
	for i in range(total_choix):
		var bouton = Button.new()
		bouton.text = liste_choix[i]
		bouton.flat = true
		bouton.alignment = HORIZONTAL_ALIGNMENT_LEFT
		bouton.pressed.connect(func(): _on_choix_clique(i))
		choice_container.add_child(bouton)
	choice_box.visible = true
	_mettre_a_jour_visuel()

func _on_choix_clique(index: int):
	index_selectionne = index
	_mettre_a_jour_visuel()
	print("🖱️ Choix sélectionné par clic : ", index_selectionne, ". En attente de validation avec A...")

func _mettre_a_jour_visuel():
	var boutons = choice_container.get_children()
	for i in range(boutons.size()):
		if i == index_selectionne:
			boutons[i].modulate = Color(1, 1, 0)
			boutons[i].grab_focus()
		else:
			boutons[i].modulate = Color(1, 1, 1)

func nettoyer_choix():
	for child in choice_container.get_children():
		child.queue_free()
	choice_box.visible = false
	total_choix = 0

func _valider_et_fermer(index_final: int):
	nettoyer_choix()
	index_selectionne = 0
	index_negatif = -1
	emit_signal("choix_confirme", index_final)

func ouvrir_fenetre():
	box.visible = true
	dialogue_ouvert = true
	self.show()
	
func fermer_fenetre():
	if box == null:
		print("⚠️ Tentative de fermer une fenêtre inexistante (box est Nil)")
		return
	box.visible = false
	dialogue_ouvert = false
	dialogue_ferme.emit()
	self.hide()

extends Control

class_name CompteurRencontre

static var instance: CompteurRencontre

@onready var v_box_container: VBoxContainer = $ScrollContainer/VBoxContainer

var bouton = preload("res://Scenes/Interfaces/Boutons/BoutonPokeCompteur.tscn")

func _ready() -> void:
	instance = self
	actualiser()

func actualiser(dernier_poke: PokemonEspece = null):
	print("actualiser, poke : ", dernier_poke)
	var compteur_de_rencontre: Dictionary = Global.personnage_actif.compteur_de_rencontre
	if dernier_poke != null:
		var quantite_dernier_poke = 1
		if compteur_de_rencontre.has(dernier_poke.resource_path):
			quantite_dernier_poke += compteur_de_rencontre[dernier_poke.resource_path]
			compteur_de_rencontre.erase(dernier_poke.resource_path)
		print("compteur_de_rencontre : ", compteur_de_rencontre)
		var nouveau_compteur: Dictionary = {dernier_poke.resource_path: quantite_dernier_poke}
		print("nouveau_compteur : ", nouveau_compteur)
		nouveau_compteur.merge(compteur_de_rencontre)
		print("nouveau_compteur : ", nouveau_compteur)
		compteur_de_rencontre = nouveau_compteur
		Global.personnage_actif.compteur_de_rencontre = compteur_de_rencontre
		SaveManager.sauvegarder()
	for enfant in v_box_container.get_children():
		enfant.queue_free()
	for poke_path in compteur_de_rencontre:
		var poke: PokemonEspece = load(poke_path)
		var btn: BoutonPokeCompteur = bouton.instantiate()
		v_box_container.add_child(btn)
		btn.texture_rect.texture = poke.icone_male
		btn.label.text = poke.nom
		btn.label_2.text = "x" + str(compteur_de_rencontre[poke_path])

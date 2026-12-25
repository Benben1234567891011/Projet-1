extends CanvasLayer

class_name InterfacePokedex

static var instance: InterfacePokedex

@onready var panel_liste: Panel = $PanelListe
@onready var bouton_infos: TextureButton = $PanelListe/BoutonInfos
@onready var bouton_mode_liste: TextureButton = $PanelListe/BoutonModeListe
@onready var bouton_retour: TextureButton = $PanelListe/BoutonRetour
@onready var winnum: Sprite2D = $PanelListe/Winnum
@onready var winsprite: Sprite2D = $PanelListe/Winsprite
@onready var v_scroll_bar: VSlider = $PanelListe/VScrollBar
@onready var arrow: Sprite2D = $PanelListe/Arrow
@onready var scroll_container: ScrollContainer = $PanelListe/ScrollContainer
@onready var v_box_container: VBoxContainer = $PanelListe/ScrollContainer/VBoxContainer

var bouton = preload("res://Scenes/Interfaces/Boutons/BoutonPokeListeDex.tscn")

func _ready() -> void:
	instance = self
	#visible = false
	actualiser()

func ouvrir():
	visible = true

func fermer():
	visible = false

func actualiser():
	for enfant in v_box_container.get_children():
		enfant.queue_free()
	var pokedex: Dictionary = {"res://Ressources/Pokemons/Bulbizarre.tres": "capture", "res://Ressources/Pokemons/Herbizarre.tres": "vu"}
	var btn_haut: BoutonPokeListeDex = bouton.instantiate()
	v_box_container.add_child(btn_haut)
	btn_haut.modulate = Color("ffffff00")
	for path_poke in pokedex:
		var poke: PokemonEspece = load(path_poke)
		var btn: BoutonPokeListeDex = bouton.instantiate()
		v_box_container.add_child(btn)
		btn.capture.visible = pokedex[path_poke] == "capture"
		btn.icone.texture = poke.icone_male
		btn.label_id.text = str(poke.id_pokedex)
		btn.label_nom.text = poke.nom
		var btn_2 = btn.duplicate()
		v_box_container.add_child(btn_2)
	var btn_bas: BoutonPokeListeDex = bouton.instantiate()
	v_box_container.add_child(btn_bas)
	btn_bas.visible = false

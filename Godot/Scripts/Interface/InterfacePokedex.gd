extends CanvasLayer

class_name InterfacePokedex

static var instance: InterfacePokedex

@onready var panel_liste: Panel = $PanelListe
@onready var bouton_infos: TextureButton = $PanelListe/BoutonInfos
@onready var bouton_mode_liste: TextureButton = $PanelListe/BoutonModeListe
@onready var bouton_retour: TextureButton = $PanelListe/BoutonRetour
@onready var winnum: Sprite2D = $PanelListe/Winnum
@onready var v_scroll_bar: VSlider = $PanelListe/VScrollBar
@onready var arrow: Sprite2D = $PanelListe/Arrow
@onready var scroll_container: ScrollContainer = $PanelListe/ScrollContainer
@onready var v_box_container: VBoxContainer = $PanelListe/ScrollContainer/VBoxContainer
@onready var marker_2d: Marker2D = $Marker2D
@onready var label_vus: Label = $PanelListe/LabelVus
@onready var label_pris: Label = $PanelListe/LabelPris

@onready var winsprite: Sprite2D = $Winsprite
@onready var label: Label = $Label
@onready var texture_rect_2: TextureRect = $TextureRect2

var bouton = preload("res://Scenes/Interfaces/Boutons/BoutonPokeListeDex.tscn")
var pokedex: ListePokedex = load("res://Ressources/Pokemons/ListePokedex.tres")

func _ready() -> void:
	instance = self
	#visible = false
	actualiser()

func ouvrir():
	visible = true

func fermer():
	visible = false

func actualiser():
	var pris: int = 0
	var vus: int = 0
	for enfant in v_box_container.get_children():
		enfant.queue_free()
	var pokedex_local: Dictionary = {"res://Ressources/Pokemons/Pokemons/Bulbizarre.tres": "capture", "res://Ressources/Pokemons/Pokemons/Herbizarre.tres": "vu"}
	var btn_haut: BoutonPokeListeDex = bouton.instantiate()
	v_box_container.add_child(btn_haut)
	btn_haut.modulate = Color("ffffff00")
	for path_poke in pokedex_local:
		var poke: PokemonEspece = load(path_poke)
		var btn: BoutonPokeListeDex = bouton.instantiate()
		v_box_container.add_child(btn)
		btn.capture.visible = pokedex_local[path_poke] == "capture"
		btn.icone.texture = poke.icone_male
		btn.label_id.text = str(poke.id_pokedex)
		btn.label_nom.text = poke.nom
		var btn_2 = btn.duplicate()
		v_box_container.add_child(btn_2)
		if pokedex_local[path_poke] == "capture":
			pris += 1
		else:
			vus += 1
	label_pris.text = "PRIS : " + str(pris)
	label_vus.text = "VUS : " + str(vus)
	var btn_bas: BoutonPokeListeDex = bouton.instantiate()
	v_box_container.add_child(btn_bas)
	btn_bas.modulate = Color("ffffff00")
	
	await get_tree().process_frame
	scroll_container.value_changed.connect(_on_value_changed)
	_on_value_changed()

func _on_value_changed():
	var btn: BoutonPokeListeDex = null
	for enfant in v_box_container.get_children():
		if "visible" in enfant:
			if enfant is BoutonPokeListeDex:
				if enfant.has_method("get_global_rect"):
					if enfant.get_global_rect().has_point(marker_2d.global_position):
						btn = enfant
	if btn == null: return
	var res_poke: PokemonEspece = pokedex.liste[int(btn.label_id.text) - 1]
	label.text = res_poke.nom
	texture_rect_2.texture = res_poke.icone_male

func infos():
	var btn: BoutonPokeListeDex = null
	for enfant in v_box_container.get_children():
		if "visible" in enfant:
			if enfant is BoutonPokeListeDex:
				if enfant.has_method("get_global_rect"):
					if enfant.get_global_rect().has_point(marker_2d.global_position):
						btn = enfant
	if btn == null: return
	var res_poke: PokemonEspece = pokedex.liste[int(btn.label_id.text) - 1]

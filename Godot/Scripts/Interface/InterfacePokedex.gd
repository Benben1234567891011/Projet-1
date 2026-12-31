extends CanvasLayer

class_name InterfacePokedex

static var instance: InterfacePokedex

var ICONES_TYPES = {
	PokemonEspece.PokemonType.NORMAL: load("res://Asset/Interface/Types/Normal.tres"),
	PokemonEspece.PokemonType.FEU: load("res://Asset/Interface/Types/Feu.tres"),
	PokemonEspece.PokemonType.EAU: load("res://Asset/Interface/Types/Eau.tres"),
	PokemonEspece.PokemonType.PLANTE: load("res://Asset/Interface/Types/Plante.tres"),
	PokemonEspece.PokemonType.ELECTRIK: load("res://Asset/Interface/Types/Electr.tres"),
	PokemonEspece.PokemonType.GLACE: load("res://Asset/Interface/Types/Glace.tres"),
	PokemonEspece.PokemonType.COMBAT: load("res://Asset/Interface/Types/Combat.tres"),
	PokemonEspece.PokemonType.POISON: load("res://Asset/Interface/Types/Poison.tres"),
	PokemonEspece.PokemonType.SOL: load("res://Asset/Interface/Types/Sol.tres"),
	PokemonEspece.PokemonType.VOL: ("res://Asset/Interface/Types/Vol.tres"),
	PokemonEspece.PokemonType.PSY: ("res://Asset/Interface/Types/Psy.tres"),
	PokemonEspece.PokemonType.INSECTE: ("res://Asset/Interface/Types/Insect.tres"),
	PokemonEspece.PokemonType.ROCHE: ("res://Asset/Interface/Types/Roche.tres"),
	PokemonEspece.PokemonType.SPECTRE: ("res://Asset/Interface/Types/Spectr.tres"),
	PokemonEspece.PokemonType.DRAGON: ("res://Asset/Interface/Types/Dragon.tres"),
	PokemonEspece.PokemonType.TENEBRES: ("res://Asset/Interface/Types/Tenebr.tres"),
	PokemonEspece.PokemonType.ACIER: ("res://Asset/Interface/Types/Acier.tres"),
	PokemonEspece.PokemonType.FEE: ("res://Asset/Interface/Types/Fee.tres")
}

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

@onready var panel_infos: Panel = $PanelInfos

@onready var panel_infos_resume: Panel = $PanelInfos/PanelInfosResume
@onready var type_1: TextureRect = $PanelInfos/PanelInfosResume/HBoxTypes/Type1
@onready var type_2: TextureRect = $PanelInfos/PanelInfosResume/HBoxTypes/Type2
@onready var label_description: Label = $PanelInfos/PanelInfosResume/LabelDescription

var bouton = preload("res://Scenes/Interfaces/Boutons/BoutonPokeListeDex.tscn")
var pokedex: ListePokedex = load("res://Ressources/Pokemons/ListePokedex.tres")

func _ready() -> void:
	instance = self
	#visible = false
	panel_infos.visible = false
	actualiser()

func ouvrir():
	visible = true

func fermer():
	visible = false

func actualiser():
	print("actu_dex")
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
	afficher_infos(res_poke, "resume")
	panel_liste.visible = false
	panel_infos.visible = true

func afficher_infos(poke: PokemonEspece, page: String = "resume"):
	if page == "resume":
		panel_infos_resume.visible = true
		type_1.texture = ICONES_TYPES[poke.types[0]]
		if poke.types.size() > 1:
			type_2.texture = ICONES_TYPES[poke.types[1]]
		else:
			type_2.texture = null
		label_description.text = poke.description

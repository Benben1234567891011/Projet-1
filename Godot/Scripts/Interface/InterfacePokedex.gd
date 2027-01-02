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

const STR_GROUPES_OEUF = {
	PokemonEspece.GroupeOeuf.AERIEN: "Aérien",
	PokemonEspece.GroupeOeuf.AMORPHE: "Amorphe",
	PokemonEspece.GroupeOeuf.AQUATIQUE_1: "Aquatique 1",
	PokemonEspece.GroupeOeuf.AQUATIQUE_2: "Aquatique 2",
	PokemonEspece.GroupeOeuf.AQUATIQUE_3: "Aquatique 3",
	PokemonEspece.GroupeOeuf.DRACONIQUE: "Draconique",
	PokemonEspece.GroupeOeuf.FEERIQUE: "Féerique",
	PokemonEspece.GroupeOeuf.HUMANOIDE: "Humanoïde",
	PokemonEspece.GroupeOeuf.INCONNU: "Inconnu",
	PokemonEspece.GroupeOeuf.INSECTOIDE: "Insectoïde",
	PokemonEspece.GroupeOeuf.METAMORPH: "Métamorph",
	PokemonEspece.GroupeOeuf.MINERAL: "Minéral",
	PokemonEspece.GroupeOeuf.MONSTRUEUX: "Monstrueux",
	PokemonEspece.GroupeOeuf.TERRESTRE: "Terrestre",
	PokemonEspece.GroupeOeuf.VEGETAL: "Végétal"
}

const STR_COURBE_EXP = {
	PokemonEspece.CourbeExp.EXP_600_000: "600 000",
	PokemonEspece.CourbeExp.EXP_800_000: "800 000",
	PokemonEspece.CourbeExp.EXP_1_000_000: "1 000 000",
	PokemonEspece.CourbeExp.EXP_1_059_860: "1 059 860",
	PokemonEspece.CourbeExp.EXP_1_250_000: "1 250 000",
	PokemonEspece.CourbeExp.EXP_1_640_000: "1 640 000"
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
@onready var label_taille: Label = $PanelInfos/PanelInfosResume/GridContainer/LabelTaille
@onready var label_poids: Label = $PanelInfos/PanelInfosResume/GridContainer/LabelPoids
@onready var label_talents: Label = $PanelInfos/PanelInfosResume/GridContainer/LabelTalents
@onready var label_objets_tenus: Label = $PanelInfos/PanelInfosResume/GridContainer/LabelObjetsTenus
@onready var label_groupe_oeuf: Label = $PanelInfos/PanelInfosResume/GridContainer/LabelGroupeOeuf
@onready var label_ev: Label = $PanelInfos/PanelInfosResume/GridContainer/LabelEV
@onready var label_exp_base: Label = $PanelInfos/PanelInfosResume/GridContainer/LabelExpBase
@onready var label_genre: Label = $PanelInfos/PanelInfosResume/GridContainer/LabelGenre
@onready var label_courbe_exp: Label = $PanelInfos/PanelInfosResume/GridContainer/LabelCourbeExp
@onready var label_taux_capture: Label = $PanelInfos/PanelInfosResume/GridContainer/LabelTauxCapture

@onready var panel_infos_capacites: Panel = $PanelInfos/PanelInfosCapacites

@onready var panel_infos_stats_base: Panel = $PanelInfos/PanelInfosStatsBase

@onready var panel_infos_faiblesses: Panel = $PanelInfos/PanelInfosFaiblesses

@onready var panel_infos_localisation: Panel = $PanelInfos/PanelInfosLocalisation

@onready var bouton_gauche: Button = $PanelInfos/HBoxContainer/BoutonGauche
@onready var label_gauche: Label = $PanelInfos/HBoxContainer/LabelGauche
@onready var label_droite: Label = $PanelInfos/HBoxContainer/LabelDroite
@onready var bouton_droite: Button = $PanelInfos/HBoxContainer/BoutonDroite
@onready var bouton_genre: Button = $PanelInfos/BoutonGenre
@onready var bouton_shiny: Button = $PanelInfos/BoutonShiny
@onready var type_1: TextureRect = $PanelInfos/HBoxTypes/Type1
@onready var type_2: TextureRect = $PanelInfos/HBoxTypes/Type2
@onready var label_description: Label = $PanelInfos/LabelDescription

var bouton = preload("res://Scenes/Interfaces/Boutons/BoutonPokeListeDex.tscn")
var pokedex: ListePokedex = load("res://Ressources/Pokemons/ListePokedex.tres")
var panels_infos: Array[String] = ["Resume", "Capacites", "Stats Base", "Faiblesses", "Localisation"]
var nodes_panels_infos = {
	"Resume": panel_infos_resume,
	"Capacites": panel_infos_capacites,
	"Stats Base": panel_infos_stats_base,
	"Faiblesses": panel_infos_faiblesses,
	"Localisation": panel_infos_localisation
}
var panel_actuel: String = "Resume"
var poke_actuel: PokemonEspece = null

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
	afficher_infos(res_poke, "Resume")
	panel_liste.visible = false
	panel_infos.visible = true

func afficher_infos(poke: PokemonEspece, page: String = "Resume"):
	poke_actuel = poke
	if page == "Resume":
		cacher_tous_les_panels_sauf_un(panel_infos_resume)
		type_1.texture = ICONES_TYPES[poke.types[0]]
		if poke.types.size() > 1:
			type_2.texture = ICONES_TYPES[poke.types[1]]
		else:
			type_2.texture = null
		label_description.text = poke.description
		label_taille.text = "Taille : " + str(poke.taille_m) + "m"
		label_poids.text = "Poids : " + str(poke.poids_kg) + "kg"
		var talents: String = ""
		for talent in poke.talent_possibles:
			talents += talent.nom
			talents += ", "
		label_talents.text = "Talents : " + talents + poke.talent_cache.nom + "(caché)"
		var i = 0
		var objets: String = ""
		for objet in poke.objets_tenus_sauvages:
			if i > 0:
				objet += " ,"
			objets += objet.nom
			i += 1
		label_objets_tenus.text = "Objets tenus : " + objets
		i = 0
		var groupes: String = ""
		for groupe in poke.groupe_oeuf:
			if i > 0:
				groupes += " ,"
			groupes += STR_GROUPES_OEUF[groupe]
			i += 1
		label_groupe_oeuf.text = "Groupe d'oeuf : " + groupes
		label_ev.text = "EV donnés : " + poke.get_ev()
		label_exp_base.text = "Exp de base : " + str(poke.exp_de_base)
		label_genre.text = "Ratio genre : " + poke.get_genre()
		label_courbe_exp.text = "Courbe d'exp : " + STR_COURBE_EXP[poke.courbe_experience]
		label_taux_capture.text = "Taux de capture : " + str(poke.taux_capture)
	panel_actuel = page
	label_gauche.text = get_panel_precedent()
	label_droite.text = get_panel_suivant()

func cacher_tous_les_panels_sauf_un(panel: Panel):
	for enfant in panel_infos.get_children():
		if enfant is Panel:
			if enfant != panel:
				enfant.visible = false
			else:
				enfant.visible = true

## Modifie l'icone
func _on_bouton_genre_pressed() -> void:
	if bouton_genre.text == "Femelle":
		if bouton_shiny.text == "Shiny":
			texture_rect_2.texture = poke_actuel.get_icone(2, false)
		else:
			texture_rect_2.texture = poke_actuel.get_icone(2, true)
		bouton_genre.text = "Mâle"
	else:
		if bouton_shiny.text == "Shiny":
			texture_rect_2.texture = poke_actuel.get_icone(1, false)
		else:
			texture_rect_2.texture = poke_actuel.get_icone(1, true)
		bouton_genre.text = "Femelle"

func _on_bouton_shiny_pressed() -> void:
	if bouton_shiny.text == "Shiny":
		if bouton_genre.text == "Femelle":
			texture_rect_2.texture = poke_actuel.get_icone(1, true)
		else:
			texture_rect_2.texture = poke_actuel.get_icone(2, true)
		bouton_shiny.text = "Normal"
	else:
		if bouton_genre.text == "Femelle":
			texture_rect_2.texture = poke_actuel.get_icone(1, false)
		else:
			texture_rect_2.texture = poke_actuel.get_icone(2, false)
		bouton_shiny.text = "Shiny"

func get_panel_precedent() -> String:
	var id = panels_infos.find(panel_actuel)
	if id == 0:
		return panels_infos[panels_infos.size() - 1]
	return panels_infos[id - 1]

func get_panel_suivant() -> String:
	var id = panels_infos.find(panel_actuel)
	if id == panels_infos.size() - 1:
		return panels_infos[0]
	return panels_infos[id + 1]

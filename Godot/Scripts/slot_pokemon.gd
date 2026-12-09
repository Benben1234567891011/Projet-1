extends TextureButton
class_name SlotPokemon

@onready var icone = $Icone
@onready var label_nom = $LabelNom
@onready var label_niv = $LabelNiveau
@onready var barre_pv = $BarrePV
@onready var label_pv_chiffres = $LabelPVChiffres
@onready var icone_objet_tenu = $IconeObjetTenu
@onready var panel_resume = $PanelResume
@onready var btn_resume = $PanelResume/BoutonResume
@onready var btn_retour = $PanelResume/BoutonRetour
@onready var bouton_choisir: Button = $PanelResume/BoutonChoisir

signal choisi

var p_index: int = -1 # [+] Sa place actuelle (0-5)

func _ready():
	panel_resume.visible = false
	bouton_choisir.visible = false
	if get_owner() != null and get_owner().peut_modif_equipe == false:
		bouton_choisir.visible = false
		bouton_choisir.pressed.connect(bouton_choisir_pressed)
	self.pressed.connect(_on_pressed)
	btn_resume.pressed.connect(_on_resume_pressed)
	btn_retour.pressed.connect(_on_retour_pressed)

func _on_pressed():
	if p_index != -1 and p_index < Global.equipe_objets.size():
		var menu_principal = get_owner()
		if menu_principal and menu_principal.has_method("fermer_tous_les_menus"):
			menu_principal.fermer_tous_les_menus()
		panel_resume.visible = true

func actualiser(poke: PokemonInstance):
	if poke == null:
		modulate.a = 0.3 # [~] On grise si vide
		icone.texture = null
		label_nom.text = "---"
		label_niv.text = ""
		barre_pv.value = 0
		label_pv_chiffres.text = ""
		icone_objet_tenu.texture = null
		return
	modulate.a = 1.0
	label_nom.text = poke.nom
	label_niv.text = str(poke.niveau)
	label_pv_chiffres.text = str(poke.pv_actuels) + "/" + str(poke.stats_max["pv"]) + "PV"
	icone.texture = poke.espece.get_icone(poke.genre, poke.est_shiny)
	barre_pv.max_value = poke.stats_max["pv"]
	barre_pv.value = poke.pv_actuels
	var ratio = float(poke.pv_actuels) / float(poke.stats_max["pv"])
	if ratio > 0.5: barre_pv.texture_progress = load("res://Asset/Interface/Equipe/Barres de PV/barre_de_pv_verte.tres")
	elif ratio > 0.2: barre_pv.texture_progress = load("res://Asset/Interface/Equipe/Barres de PV/barre_de_pv_jaune.tres")
	else: barre_pv.texture_progress = load("res://Asset/Interface/Equipe/Barres de PV/barre_de_pv_rouge.tres")
	if poke.objet_tenu != null:
		icone_objet_tenu.texture = poke.objet_tenu.icone
		icone_objet_tenu.size.x = 16

# ======================================================
# --- SYSTEME DE DRAG & DROP (Natif Godot) ---
# ======================================================
func _get_drag_data(at_position: Vector2) -> Variant:
	if get_owner() == null or get_owner().peut_modif_equipe == false: return
	if p_index == -1 or p_index >= Global.equipe_objets.size():
		return null
	var preview = TextureRect.new()
	preview.texture = icone.texture
	preview.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	preview.custom_minimum_size = Vector2(64, 64)
	set_drag_preview(preview)
	return p_index

func _can_drop_data(at_position: Vector2, data: Variant) -> bool:
	if get_owner() == null or get_owner().peut_modif_equipe == false: return false
	return typeof(data) == TYPE_INT

func _drop_data(at_position: Vector2, data: Variant) -> void:
	if get_owner() == null or get_owner().peut_modif_equipe == false: return
	var index_depart = data
	var index_arrivee = p_index
	if index_depart != index_arrivee:
		Global.permuter_pokemon_equipe(index_depart, index_arrivee)
		if get_owner().has_method("actualiser_interface"):
			get_owner().actualiser_interface()

func _on_resume_pressed():
	if InterfaceResumePokemon.instance:
		InterfaceResumePokemon.instance.ouvrir(Global.equipe_objets[p_index])
		panel_resume.visible = false
	else:
		print("❌ Erreur : InterfaceResumePokemon introuvable dans la scène !")

func bouton_choisir_pressed():
	choisi.emit(p_index)

func _on_retour_pressed():
	panel_resume.visible = false

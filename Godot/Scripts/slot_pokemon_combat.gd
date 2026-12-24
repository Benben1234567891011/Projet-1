extends Button
class_name SlotPokemonCombat

@onready var sub_viewport_container: SubViewportContainer = $SubViewportContainer
@onready var icone = $SubViewportContainer/SubViewport/Icone
@onready var label_nom = $SubViewportContainer/SubViewport/LabelNom
@onready var label_niv = $SubViewportContainer/SubViewport/LabelNiveau
@onready var barre_pv = $SubViewportContainer/SubViewport/BarrePV
@onready var label_pv_chiffres = $SubViewportContainer/SubViewport/LabelPVChiffres
@onready var icone_objet_tenu = $SubViewportContainer/SubViewport/IconeObjetTenu
@onready var panel_resume = $SubViewportContainer/SubViewport/PanelResume
@onready var btn_resume = $SubViewportContainer/SubViewport/PanelResume/BoutonResume
@onready var btn_choisir: Button = $SubViewportContainer/SubViewport/PanelResume/BoutonChoisir
@onready var btn_retour = $SubViewportContainer/SubViewport/PanelResume/BoutonRetour

var p_index: int = -1 # [+] Sa place actuelle (0-5)

static var instance: SlotPokemonCombat

func _ready():
	instance = self
	panel_resume.visible = false
	self.pressed.connect(_on_pressed)
	btn_retour.pressed.connect(_on_retour_pressed)

func _on_pressed():
	if p_index != -1 and p_index < Global.equipe_objets.size():
		if InterfaceEquipeCombat.instance and InterfaceEquipeCombat.instance.has_method("fermer_tous_les_menus"):
			InterfaceEquipeCombat.instance.fermer_tous_les_menus()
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
		#icone_objet_tenu.size.x = 16
	for enfant in panel_resume.get_children():
		enfant.queue_free()
	print("state : ", InterfaceEquipeCombat.instance.state)
	if InterfaceEquipeCombat.instance.state == InterfaceEquipeCombat.instance.State.OVERWORLD:
		var btn = Button.new()
		btn.propagate_maximum_size = true
		btn.size_flags_vertical = Control.SIZE_EXPAND_FILL
		btn.add_theme_font_override("font", load("res://Asset/Fonts/PokemonDS.ttf"))
		btn.add_theme_font_size_override("font_size", 24)
		btn.add_theme_stylebox_override("normal", load("res://Asset/Styles/StyleBoxFlatBoutonResume.tres"))
		btn.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		var bouton_resume = btn.duplicate()
		bouton_resume.text = "Resume"
		panel_resume.add_child(bouton_resume)
		btn_resume = bouton_resume
		btn_resume.pressed.connect(_on_resume_pressed)
		var bouton_retour = btn.duplicate()
		bouton_retour.text = "Retour"
		panel_resume.add_child(bouton_retour)
		btn_retour = bouton_retour
		btn_retour.pressed.connect(_on_retour_pressed)
	else:
		var btn = Button.new()
		btn.propagate_maximum_size = true
		btn.size_flags_vertical = Control.SIZE_EXPAND_FILL
		btn.add_theme_font_override("font", load("res://Asset/Fonts/PokemonDS.ttf"))
		btn.add_theme_font_size_override("font_size", 24)
		btn.add_theme_stylebox_override("normal", load("res://Asset/Styles/StyleBoxFlatBoutonResume.tres"))
		btn.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		var bouton_resume = btn.duplicate()
		bouton_resume.text = "Resume"
		panel_resume.add_child(bouton_resume)
		btn_resume = bouton_resume
		btn_resume.pressed.connect(_on_resume_pressed)
		var bouton_choisir = btn.duplicate()
		bouton_choisir.text = "Choisir"
		panel_resume.add_child(bouton_choisir)
		btn_choisir = bouton_choisir
		btn_choisir.pressed.connect(_on_bouton_choisir_pressed)
		var bouton_retour = btn.duplicate()
		bouton_retour.text = "Retour"
		panel_resume.add_child(bouton_retour)
		btn_retour = bouton_retour
		btn_retour.pressed.connect(_on_retour_pressed)

# ======================================================
# --- SYSTEME DE DRAG & DROP (Natif Godot) ---
# ======================================================
func _get_drag_data(at_position: Vector2) -> Variant:
	print("_get_drag_data, state : ", InterfaceEquipeCombat.instance.state)
	if InterfaceEquipeCombat.instance.state != InterfaceEquipeCombat.State.OVERWORLD: return
	print("_get_drag_data, 0")
	if p_index == -1 or p_index >= Global.equipe_objets.size():
		return null
	print("_get_drag_data, 1")
	var preview = TextureRect.new()
	preview.texture = icone.texture
	preview.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	preview.custom_minimum_size = Vector2(64, 64)
	set_drag_preview(preview)
	print("_get_drag_data, 2, p_index : ", p_index)
	InterfaceEquipeCombat.instance.tout_mettre_ignore()
	return p_index

func _can_drop_data(at_position: Vector2, data: Variant) -> bool:
	print("_can_drop_data, state : ", InterfaceEquipeCombat.instance.state, ", data : ", data, ", type : ", typeof(data))
	if InterfaceEquipeCombat.instance.state != InterfaceEquipeCombat.State.OVERWORLD: return false
	return typeof(data) == TYPE_INT

func _drop_data(at_position: Vector2, data: Variant) -> void:
	print("_drop_data, state : ", InterfaceEquipeCombat.instance.state)
	InterfaceEquipeCombat.instance.tout_mettre_pass()
	if InterfaceEquipeCombat.instance.state != InterfaceEquipeCombat.State.OVERWORLD: return
	var index_depart = data
	var index_arrivee = p_index
	if index_depart != index_arrivee:
		Global.permuter_pokemon_equipe(index_depart, index_arrivee)
		InterfaceEquipeCombat.instance.actualiser_interface()

func _on_resume_pressed():
	if InterfaceResumePokemon.instance:
		InterfaceResumePokemon.instance.ouvrir(Global.equipe_objets[p_index])
		panel_resume.visible = false
	else:
		print("❌ Erreur : InterfaceResumePokemon introuvable dans la scène !")

func _on_bouton_choisir_pressed():
	if InterfaceEquipeCombat.instance.state == InterfaceEquipeCombat.instance.State.BATTLE_KO or InterfaceEquipeCombat.instance.state == InterfaceEquipeCombat.instance.State.BATTLE:
		if SceneCombat.instance.equipe_joueur[p_index].est_ko == true: return
		if SceneCombat.instance.poke_joueur == SceneCombat.instance.equipe_joueur[p_index]: return
	Global.id_poke_choisi = p_index
	InterfaceEquipeCombat.instance.poke_choisi.emit()
	InterfaceEquipeCombat.instance.fermer()

func _on_retour_pressed():
	panel_resume.visible = false

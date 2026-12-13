extends TextureButton
class_name SlotPokemonCombat

@onready var icone = $Icone
@onready var label_nom = $LabelNom
@onready var label_niv = $LabelNiveau
@onready var barre_pv = $BarrePV
@onready var label_pv_chiffres = $LabelPVChiffres
@onready var icone_objet_tenu = $IconeObjetTenu
@onready var panel_resume = $PanelResume
@onready var btn_resume = $PanelResume/BoutonResume
@onready var btn_retour = $PanelResume/BoutonRetour

var p_index: int = -1 # [+] Sa place actuelle (0-5)

func _ready():
	panel_resume.visible = false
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
		#icone_objet_tenu.size.x = 16

func _on_resume_pressed():
	if InterfaceResumePokemon.instance:
		InterfaceResumePokemon.instance.ouvrir(Global.equipe_objets[p_index])
		panel_resume.visible = false
	else:
		print("❌ Erreur : InterfaceResumePokemon introuvable dans la scène !")

func _on_bouton_choisir_pressed():
	var scene_combat = get_tree().current_scene
	if scene_combat is SceneCombat:
		scene_combat._valider_choix_pokemon(p_index)
	else:
		print("scene actuelle n'est pas pas un SceneCombat, scene_combat : ", scene_combat.get_class())

func _on_retour_pressed():
	panel_resume.visible = false

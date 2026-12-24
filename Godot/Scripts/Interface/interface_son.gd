extends CanvasLayer

class_name InterfaceSon

static var instance: InterfaceSon

@onready var slider_sfx: HSlider = $SFXHSlider
@onready var slider_bgm: HSlider = $BGMHSlider
@onready var bouton_fermer: Button = $BoutonFermer
@onready var label_sfx: Label = $LabelSFX
@onready var label_bgm: Label = $LabelBGM

func _ready():
	instance = self
	visible = false
	label_sfx.text = "SFX : " + str(SoundManager.volume_actuel_sfx) + " %"
	label_bgm.text = "BGM : " + str(SoundManager.volume_actuel_bgm) + " %"
	slider_bgm.value_changed.connect(_on_slider_bgm_changed)
	slider_sfx.value_changed.connect(_on_slider_sfx_changed)
	bouton_fermer.pressed.connect(fermer)
	

func ouvrir():
	visible = true

func fermer():
	visible = false
	SaveManager.sauvegarder()

func _on_slider_bgm_changed(value: float):
	SoundManager.changer_volume_bgm(value)
	label_bgm.text = "BGM : " + str(value) + " %"
	if Global.personnage_actif:
		Global.personnage_actif.volume_bgm = value
	SaveManager.sauvegarder()

func _on_slider_sfx_changed(value: float):
	SoundManager.changer_volume_sfx(value)
	if not SoundManager.son_en_ecoute:
		SoundManager.play_sfx(SoundManager.bump)
	label_sfx.text = "SFX : " + str(value) + " %"
	if Global.personnage_actif:
		Global.personnage_actif.volume_sfx = value
	SaveManager.sauvegarder()

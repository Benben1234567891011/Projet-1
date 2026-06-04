extends CanvasLayer

signal touche_cliquee(caractere: String)

@onready var key_short: TextureRect = $KeyShort

const COLONNES = 10
const LIGNES = 5

var caracteres_maj = [
	"A", "B", "C", "D", "E", "F", "G", "H", "I", "J",
	"K", "L", "M", "N", "O", "P", "Q", "R", "S", "T",
	"U", "V", "W", "X", "Y", "Z", "0", "1", "2", "3",
	"4", "5", "6", "7", "8", "9", "_", "<-", "entree", "+",
	"ctrl", "alt", "sch", "left", "right", "up", "down", "espace", "", ""
]

var caracteres_min = [
	"a", "b", "c", "d", "e", "f", "g", "h", "i", "j",
	"k", "l", "m", "n", "o", "p", "q", "r", "s", "t",
	"u", "v", "w", "x", "y", "z", "0", "1", "2", "3",
	"4", "5", "6", "7", "8", "9", "_", "<-", "entree", "+",
	"ctrl", "alt", "sch", "left", "right", "up", "down", "espace", "", ""
]

var caracteres = caracteres_maj
var est_en_majuscules: bool = true

func _ready() -> void:
	key_short.gui_input.connect(_on_texture_clavier_input)

func _on_texture_clavier_input(event: InputEvent) -> void:
	if not visible: return
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var pos_clic = event.position
		var taille_image = key_short.size
		var largeur_touche = taille_image.x / COLONNES
		var hauteur_touche = taille_image.y / LIGNES
		var col_cliquee = int(pos_clic.x / largeur_touche)
		var lig_cliquee = int(pos_clic.y / hauteur_touche)
		col_cliquee = clamp(col_cliquee, 0, COLONNES -1)
		lig_cliquee = clamp(lig_cliquee, 0, LIGNES -1)
		var index_caractere = (lig_cliquee * COLONNES) + col_cliquee
		if index_caractere < caracteres.size():
			var car = caracteres[index_caractere]
			if car != "":
				touche_cliquee.emit(car)
				print(car)

func _unhandled_input(event: InputEvent) -> void:
	if not visible: return
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_BACKSPACE:
			touche_cliquee.emit("<-")
			return
		if event.keycode == KEY_SPACE:
			touche_cliquee.emit("espace")
			return
		if event.keycode == KEY_ENTER or event.keycode == KEY_KP_ENTER:
			touche_cliquee.emit("entree")
			return
		if event.keycode == KEY_SHIFT:
			touche_cliquee.emit("sch")
			return
		var touche_texte = OS.get_keycode_string(event.keycode)
		if touche_texte in caracteres and touche_texte.length() == 1:
			touche_cliquee.emit(touche_texte)
			print(touche_texte)

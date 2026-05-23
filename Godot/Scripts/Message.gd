extends Resource
class_name Message

@export var id: String = ""
@export var expediteur: String = ""
@export var destinataire: String = ""
@export var titre: String = ""
@export var contenu: String = ""
var date: String = _get_date_actuelle()
var lu: bool = false
@export var type: String = "recu" # "recu" ou "envoye"

# --- PIECES JOINTES ---
@export var piece_jointe_argent: int = 0

# TODO : remplacer par ressource pokemon quand le systmem sera implementé
@export var piece_jointe_pokemon_1: String = ""
@export var piece_jointe_pokemon_2: String = ""
@export var piece_jointe_pokemon_3: String = ""
@export var piece_jointe_pokemon_4: String = ""
@export var piece_jointe_pokemon_5: String = ""

@export var piece_jointe_objet_1: String = ""
@export var piece_jointe_objet_2: String = ""
@export var piece_jointe_objet_3: String = ""
@export var piece_jointe_objet_4: String = ""
@export var piece_jointe_objet_5: String = ""
@export var piece_jointe_objet_6: String = ""

var piece_jointe_recuperee: bool = false

func _get_date_actuelle():
	var datetime = Time.get_datetime_dict_from_system()
	return "%02d/%02d/%04d %02dh%02dmin%02ds" % [datetime.day, datetime.month, datetime.year, datetime.hour, datetime.minute, datetime.second]

func to_dict() -> Dictionary:
	return {
	"id": id,
	"expediteur": expediteur,
	"destinataire": destinataire,
	"titre": titre,
	"contenu": contenu,
	"date": date,
	"lu": lu,
	"type": type,
	"piece_jointe_argent": piece_jointe_argent,
	"piece_jointe_pokemon_1": piece_jointe_pokemon_1,
	"piece_jointe_pokemon_2": piece_jointe_pokemon_2,
	"piece_jointe_pokemon_3": piece_jointe_pokemon_3,
	"piece_jointe_pokemon_4": piece_jointe_pokemon_4,
	"piece_jointe_pokemon_5": piece_jointe_pokemon_5,
	"piece_jointe_objet_1": piece_jointe_objet_1,
	"piece_jointe_objet_2": piece_jointe_objet_2,
	"piece_jointe_objet_3": piece_jointe_objet_3,
	"piece_jointe_objet_4": piece_jointe_objet_4,
	"piece_jointe_objet_5": piece_jointe_objet_5,
	"piece_jointe_objet_6": piece_jointe_objet_6,
	"piece_jointe_recuperee": piece_jointe_recuperee
	}

static func from_dict(d: Dictionary) -> Message:
	var msg = Message.new()
	msg.id = d.get("id", "")
	msg.expediteur = d.get("expediteur", "")
	msg.destinataire = d.get("destinataire", "")
	msg.titre = d.get("titre", "")
	msg.contenu = d.get("contenu", "")
	msg.date = d.get("date", "")
	msg.lu = d.get("lu", false)
	msg.type = d.get("type", "recu")
	msg.piece_jointe_argent = d.get("piece_jointe_argent", 0)
	msg.piece_jointe_pokemon_1 = d.get("piece_jointe_pokemon_1", "")
	msg.piece_jointe_pokemon_2 = d.get("piece_jointe_pokemon_2", "")
	msg.piece_jointe_pokemon_3 = d.get("piece_jointe_pokemon_3", "")
	msg.piece_jointe_pokemon_4 = d.get("piece_jointe_pokemon_4", "")
	msg.piece_jointe_pokemon_5 = d.get("piece_jointe_pokemon_5", "")
	msg.piece_jointe_objet_1 = d.get("piece_jointe_objet_1", "")
	msg.piece_jointe_objet_2 = d.get("piece_jointe_objet_2", "")
	msg.piece_jointe_objet_3 = d.get("piece_jointe_objet_3", "")
	msg.piece_jointe_objet_4 = d.get("piece_jointe_objet_4", "")
	msg.piece_jointe_objet_5 = d.get("piece_jointe_objet_5", "")
	msg.piece_jointe_objet_6 = d.get("piece_jointe_objet_6", "")
	msg.piece_jointe_recuperee = d.get("piece_jointe_recuperee", false)
	return msg

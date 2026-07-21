extends Resource
class_name Personnage

@export var nom: String = ""
@export var derniere_maj: float = 0.0
@export var genre: String = ""
@export var etat_jeu: Dictionary = {}
@export var messages: Array[Message] = []
@export var volume_sfx: float = 100.0
@export var volume_bgm: float = 100.0
@export var inventaire: Dictionary = {} # Format : {"id_objet": quantite}
@export var save_pnjs: Dictionary = {}
@export var argent: int = 0
@export var rival_nom: String = ""
@export var rival_genre: String = ""
@export var equipe: Array[Dictionary] = [] # Max 6
@export var pc_boites: Array = [] # Tableau de 32 Tableaux (Boîtes)

func to_dict() -> Dictionary:
	return {
		"nom": nom,
		"derniere_maj": derniere_maj,
		"genre": genre,
		"etat_jeu": etat_jeu,
		"messages": messages.map(func(m): return m.to_dict()),
		"volume_sfx": volume_sfx,
		"volume_bgm": volume_bgm,
		"inventaire": inventaire,
		"save_pnjs": save_pnjs,
		"argent": argent,
		"rival_nom": rival_nom,
		"rival_genre": rival_genre,
		"equipe": equipe,
		"pc_boites": pc_boites
	}

static func from_dict(d: Dictionary) -> Personnage:
	var perso = Personnage.new()
	if d == null: return perso
	
	perso.nom = d.get("nom", "Inconnu")
	perso.derniere_maj = d.get("derniere_maj", 0.0)
	perso.genre = d.get("genre", "garcon")
	perso.etat_jeu = d.get("etat_jeu", {}).duplicate()
	
	perso.messages.clear()
	var raw_messages = d.get("messages", [])
	if raw_messages is Array:
		for m_dict in raw_messages:
			if m_dict is Dictionary:
				var msg_obj = Message.from_dict(m_dict)
				if msg_obj:
					perso.messages.append(msg_obj)
	perso.volume_sfx = d.get("volume_sfx", 100.0)
	perso.volume_bgm = d.get("volume_bgm", 100.0)
	perso.inventaire = d.get("inventaire", {}).duplicate()
	perso.save_pnjs = d.get("save_pnjs", {})
	perso.argent = d.get("argent", 0)
	perso.rival_nom = d.get("rival_nom", "")
	perso.rival_genre = d.get("rival_genre", "")
	var data_equipe = d.get("equipe", [])
	if data_equipe is Array:
		perso.equipe.assign(data_equipe)
	var data_pc = d.get("pc_boites", [])
	if data_pc is Array:
		perso.pc_boites.assign(data_pc)
	if perso.pc_boites.is_empty():
		for i in range(32):
			var boite_vide = []
			for slot in range(30):
				boite_vide.append(null)
			perso.pc_boites.append(boite_vide)
	return perso

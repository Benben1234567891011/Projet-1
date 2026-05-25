extends Node

var liste_objets: Dictionary = {}

func _ready() -> void:
	_crteer_objets_du_jeu()

func _crteer_objets_du_jeu():
	# --- POTION ---
	var potion = Objet.new()
	potion.id = "potion"
	potion.nom = "Potion"
	potion.description = "Restaure 20 PV à un Pokemon blessé."
	potion.type = Objet.TypeObjet.SOINS
	potion.icone = preload("res://Asset/Icones/Potion.png")
	potion.prix_achat = 300
	potion.utilisable_en_combat = true
	potion.utilisable_en_combat_dresseur = true
	liste_objets[potion.id] = potion
	
	# --- POKEBALL ---
	var pokeball = Objet.new()
	pokeball.id = "pokeball"
	pokeball.nom = "Pokéball"
	pokeball.description = "Un appareil permettant de capturer des Pokémons sauvages."
	pokeball.type = Objet.TypeObjet.BALLS
	pokeball.icone = preload("res://Asset/Icones/Pokeball.png")
	pokeball.prix_achat = 200
	pokeball.utilisable_en_combat = true
	pokeball.utilisable_en_combat_dresseur = false
	liste_objets[pokeball.id] = pokeball

func get_objet(id_objet: String) -> Objet:
	id_objet = id_objet.to_lower().strip_edges()
	if liste_objets.has(id_objet):
		return liste_objets[id_objet]
	print("⚠️ ItemDatabase : L'objet '", id_objet, "' n'existe pas dans la base de données !")
	return null

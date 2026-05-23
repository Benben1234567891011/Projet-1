extends Node

const PORT = 12345
const PLAYER_SCENE = preload("res://Scenes/JoueurDistant.tscn")

var mon_pseudo: String = Global.personnage_actif.nom if Global.personnage_actif else "Joueur"

func _ready() -> void:
	multiplayer.peer_connected.connect(_on_peer_connected)
	multiplayer.peer_disconnected.connect(_on_peer_disconnected)
	if OS.get_cmdline_args().has("--server"):
		lancer_serveur()
	else:
		rejoindre_partie()

func lancer_serveur():
	var peer = ENetMultiplayerPeer.new()
	peer.create_server(PORT)
	multiplayer.multiplayer_peer = peer
	print("Serveur lancé sur le port ", PORT)
	_add_player(1, mon_pseudo)

func rejoindre_partie():
	var peer = ENetMultiplayerPeer.new()
	peer.create_client("127.0.0.1", PORT)# "127.0.0.1" = ton propre PC
	multiplayer.multiplayer_peer = peer
	print("Tentative de connexion au serveur...")

func _on_peer_connected(id):
	print("Joueur connecté : ", id)
	if multiplayer.is_server():
		_add_player(id, mon_pseudo)
		for player in get_node("/root/InterieurMaison1Etage1/AutresJoueurs").get_children():
			rpc_id(id, "sync_pseudo", int(player.name), player.pseudo)

func _on_peer_disconnected(id):
	print("Joueur déconnecté : ", id)

func _add_player(id: int, pseudo_joueur: String):
	var p = PLAYER_SCENE.instantiate()
	p.name = str(id)
	p.pseudo = pseudo_joueur
	get_node("/root/InterieurMaison1Etage1/AutresJoueurs").add_child(p)
	if multiplayer.is_server():
		rpc("sync_pseudo", id, pseudo_joueur)

@rpc("authority", "call_remote", "reliable")
func sync_pseudo(id, pseudo):
	var player_node = get_node_or_null("/root/InterieurMaison1Etage1/AutresJoueurs/" + str(id))
	if player_node:
		player_node.pseudo = pseudo
		player_node.label_pseudo.text = pseudo

extends Node

const WSS_URL = "wss://ldqeafoqpfshujkxqwzk.supabase.co/realtime/v1/websocket"

var socket: WebSocketPeer = WebSocketPeer.new()
var est_connecte: bool = false
var canal_actuel: String = ""
var ref_id: int = 1
var join_ref: String = "1"

var joueurs_distants: Dictionary = {}
var joueur_distant_scene = preload("res://Scenes/JoueurDistant.tscn")

func _ready():
	set_process(false)
	get_tree().node_added.connect(_on_scene_changee)

func demarrer_mmo():
	if est_connecte: return
	# Connexion au serveur Realtime de Supabase
	var url_complete = WSS_URL + "?apikey=" + SupabaseManager.ANON_KEY + "&vsn=2.0.0"
	var err = socket.connect_to_url(url_complete)
	if err == OK:
		print("MMO : Tentative de connexion WebSocket...")
		set_process(true)
		
		# On crée un timer pour envoyer un "ping" (heartbeat) toutes les 30 secondes
		# pour que Supabase ne ferme pas la connexion
		var timer = Timer.new()
		timer.wait_time = 30.0
		timer.autostart = true
		timer.timeout.connect(func():
			if est_connecte:
				socket.send_text(JSON.stringify({"topic":"phoenix","event":"heartbeat","payload":{},"ref":str(ref_id)}))
				ref_id += 1
		)
		add_child(timer)

func _process(_delta):
	socket.poll()
	var state = socket.get_ready_state()
	
	if state == WebSocketPeer.STATE_OPEN:
		if not est_connecte:
			print("MMO : Connecté au serveur Realtime !")
			est_connecte = true
			# On rejoint immédiatement la map où est notre joueur
			if get_tree().current_scene:
				rejoindre_canal_map(get_tree().current_scene.name)
			else:
				print("⚠️ Impossible de rejoindre le canal : current_scene est NULL")
		
		while socket.get_available_packet_count() > 0:
			var packet = socket.get_packet()
			var text = packet.get_string_from_utf8()
			_traiter_message_serveur(text)
	
	elif state == WebSocketPeer.STATE_CLOSED:
		if est_connecte:
			print("MMO : Déconnecté du serveur.")
			est_connecte = false

# --- PROTOCOLE SUPABASE REALTIME (Phoenix) ---

func rejoindre_canal_map(nom_map: String):
	if not est_connecte: return
	
	if canal_actuel != "":
		_quitter_canal(canal_actuel)
	
	canal_actuel = "realtime:map_" + nom_map.to_lower().strip_edges()
	join_ref = str(ref_id)
	print("MMO : Connexion au canal de la map : ", canal_actuel)
	
	# Rejoindre le canal (Event phx_join)
	var message = {
		"topic": canal_actuel,
		"event": "phx_join",
		"payload": {
			"config": {
				"broadcast": {"ack": false, "self": false},
				"presence": {"key": Global.compte_pseudo}
			},
			"access_token": SupabaseManager._token.strip_edges()
		},
		"ref": str(ref_id),
		"join_ref": join_ref
	}
	ref_id += 1
	socket.send_text(JSON.stringify(message))
	print("MMO : Demande de jointure envoyée pour ", canal_actuel)

func _quitter_canal(nom_canal: String):
	var message = {
		"topic": nom_canal,
		"event": "phx_leave",
		"payload": {},
		"ref": str(ref_id),
		"join_ref": "1"
	}
	ref_id += 1
	socket.send_text(JSON.stringify(message))

func _envoyer_heartbeat():
	if not est_connecte: return
	var message = {
		"topic": "phoenix",
		"event": "heartbeat",
		"payload": {},
		"ref": str(ref_id)
	}
	ref_id += 1
	socket.send_text(JSON.stringify(message))

# Envoie notre position à tous les autres joueurs de la map
func diffuser_notre_mouvement(pos: Vector2, dir: String, anim: String):
	if not est_connecte or canal_actuel == "" or Global.compte_pseudo == "": return
	
	var donnees = {
		"id": Global.compte_pseudo, # On utilise le pseudo unique comme ID
		"nom": Global.compte_pseudo,
		"x": pos.x,
		"y": pos.y,
		"dir": dir,
		"anim": anim
	}
	
	var message = {
		"topic": canal_actuel,
		"event": "broadcast",
		"payload": {
			"type": "broadcast",
			"event": "move",
			"payload": {
				"id": Global.compte_pseudo, # On utilise le pseudo unique comme ID
				"nom": Global.personnage_actif.nom,
				"x": pos.x,
				"y": pos.y,
				"dir": dir,
				"anim": anim
			}
		},
		"ref": str(ref_id),
		"join_ref": join_ref
	}
	socket.send_text(JSON.stringify(message))
	ref_id += 1

# --- TRAITEMENT DES MESSAGES ---

func _traiter_message_serveur(text: String):
	print("REÇU DU SERVEUR : ", text)
	if "move" in text:
		print(">>> MOUVEMENT DÉTECTÉ : ", text)
	
	var json_obj = JSON.new()
	if json_obj.parse(text) != OK: return
	
	var msg = json_obj.data
	var event = msg.get("event")
	
	if event == "phx_reply":
		var p = msg.get("payload", {})
		print("MMO : Réponse du serveur (Status) : ", p.get("status"))
		return
	
	if event == "broadcast":
		var payload_wrapper = msg.get("payload", {})
		var sub_event = payload_wrapper.get("event")
		
		if sub_event == "move":
			var data = payload_wrapper.get("payload", {})
			_gerer_mouvement_joueur_distant(data)

func _gerer_mouvement_joueur_distant(data: Dictionary):
	var p_id = data.get("id", "")
	print("--- MMO RECEPCION ---")
	print("Données reçues pour : ", p_id)
	if p_id == "" or p_id == Global.compte_pseudo:
		print("Ignoré (soit vide, soit c'est moi-même)")
		return # On ignore nos propres messages
	
	var p_nom = data.get("nom", "Joueur")
	var pos = Vector2(data.get("x", 0), data.get("y", 0))
	var dir = data.get("dir", "bas")
	var anim = data.get("anim", "idle")
	
	# Si le joueur n'est pas encore sur notre écran, on le fait apparaître
	if not joueurs_distants.has(p_id):
		print("Tentative d'apparition de : ", p_nom, " à la position : ", pos)
		var nouveau_joueur = joueur_distant_scene.instantiate()
		nouveau_joueur.pseudo = p_nom
		nouveau_joueur.global_position = pos
		
		# On cherche un conteneur spécifique ou on met à la racine de la map
		var conteneur = get_tree().current_scene.find_child("AutresJoueurs", true, false)
		if conteneur:
			conteneur.add_child(nouveau_joueur)
		else:
			get_tree().current_scene.add_child(nouveau_joueur)
		joueurs_distants[p_id] = nouveau_joueur
		print("MMO : ", p_nom, " est apparu sur la map !")
	
	# Mise à jour du joueur (Mouvement + Anim)
	var instance = joueurs_distants[p_id]
	if is_instance_valid(instance):
		instance.mettre_a_jour(pos, dir, anim)
	else:
		# Nettoyage si le nœud a été supprimé
		joueurs_distants.erase(p_id)
		print("joueurs_distants.erase(p_id)")

func nettoyer_tous_les_joueurs():
	for p_id in joueurs_distants:
		var instance = joueurs_distants[p_id]
		if is_instance_valid(instance):
			instance.queue_free()
	joueurs_distants.clear()

func _on_scene_changee(node):
	if node is Window: return # Ignore les popups
	if est_connecte and node.get_parent() == get_tree().root:
		# On attend un frame que la scène soit bien en place
		await  get_tree().process_frame
		rejoindre_canal_map(node.name)

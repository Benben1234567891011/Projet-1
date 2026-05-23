extends Node

const URL = "https://ldqeafoqpfshujkxqwzk.supabase.co"
const ANON_KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImxkcWVhZm9xcGZzaHVqa3hxd3prIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzgwMTY5MzIsImV4cCI6MjA5MzU5MjkzMn0.hY3muru-3fpxmhvJ57kb3bR_M4YFqPdsiKv3q60vQ_Q"

var _token: String = ""
var est_connecte: bool = false

signal connexion_reussie
signal connexion_echouee(erreur: String)
signal inscription_reussie
signal inscription_echouee(erreur: String)

func _ready():
	pass

func _get_headers(use_auth: bool = true) -> PackedStringArray:
	var headers: Array[String] = [
		"Content-Type: application/json",
		"apikey: " + ANON_KEY
	]
	if OS.has_feature("web"):
		headers.append("Accept-Encoding: identity")
	if use_auth and _token != "":
		headers.append("Authorization: Bearer " + _token)
	else:
		headers.append("Authorization: Bearer " + ANON_KEY)
	return PackedStringArray(headers)

func inscrire(email_tech: String, pseudo: String, mdp: String, vrai_email: String):
	var http = HTTPRequest.new()
	add_child(http)
	http.request_completed.connect(func(result, code, headers, body):
		var res_text = body.get_string_from_utf8()
		var reponse = JSON.parse_string(res_text)
		if code == 200 or code == 201:
			# --- FIX ICI : On cherche l'ID soit à la racine, soit dans l'objet "user" ---
			var user_id = null
			if reponse.has("id"):
				user_id = reponse["id"]
			elif reponse.has("user") and reponse["user"].has("id"):
				user_id = reponse["user"]["id"]
			if user_id != null:
				print("Signup réussi ! Création du profil pour l'ID : ", user_id)
				_enregister_dans_Profils(user_id, pseudo, email_tech, vrai_email)
				inscription_reussie.emit()
			else:
				print("Erreur : Compte créé mais ID introuvable dans la réponse : ", res_text)
				inscription_echouee.emit("Erreur de structure de données")
		else:
			print("ERREUR SIGNUP (Code ", code, ") : ", res_text)
			var msg = "Erreur"
			if reponse and reponse.has("msg"): msg = reponse["msg"]
			inscription_echouee.emit(msg)
		http.queue_free()
	)
	var data = JSON.stringify({
		"email": email_tech,
		"password": mdp,
		"data": {"pseudo": pseudo, "vrai_email": vrai_email} # Stocké en métadonnées
	})
	http.request(URL + "/auth/v1/signup", _get_headers(false), HTTPClient.METHOD_POST, data)
	print(URL + "/auth/v1/signup", _get_headers(false), HTTPClient.METHOD_POST, data)

func _enregister_dans_Profils(id: String, pseudo: String, email_tech: String, vrai_email: String):
	var http = HTTPRequest.new()
	add_child(http)
	var data = JSON.stringify({
		"id": id,
		"pseudo": pseudo,
		"email": vrai_email,
		"email_technique": email_tech,
		"data_save": [], # On initialise la save vide
		"perso_actif": "",
		"liste_noms": []
	})
	var url = URL + "/rest/v1/Profils"
	http.request_completed.connect(func(result, code, headers, body):
		print("Réponse création profil (Code ", code, ") : ", body.get_string_from_utf8())
		http.queue_free()
	)
	http.request(url, _get_headers(false), HTTPClient.METHOD_POST, data)

func connecter(identifiant: String, mdp: String):
	# Si l'identifiant contient un @, c'est un email
	if "@" in identifiant:
		_tentative_connexion_auth(identifiant, mdp)
	else:
		# Sinon, on cherche l'email via le pseudo dans la table 'Profils'
		_chercher_email_par_pseudo(identifiant, mdp)

func _chercher_email_par_pseudo(pseudo: String, mdp: String):
	var http = HTTPRequest.new()
	add_child(http)
	
	http.timeout = 5.0
	
	# On filtre la table Profils pour trouver le pseudo
	var url_query = URL + "/rest/v1/Profils?pseudo=eq." + pseudo + "&select=email_technique"
	
	http.request_completed.connect(func(result, code, headers, body):
		if result != HTTPRequest.RESULT_SUCCESS:
			print("Pas d'internet détecté.")
			connexion_echouee.emit("OFFLINE")
			http.queue_free()
			return
		var res_text = body.get_string_from_utf8()
		var res = JSON.parse_string(res_text)
		
		print("Debug Connexion - Code: ", code, " Réponse: ", res_text)
		
		if res is Array and res.size() > 0:
			var email_trouve = res[0].get("email_technique")
			print("Pseudo trouvé ! Email associé : ", email_trouve)
			_tentative_connexion_auth(email_trouve, mdp)
		else:
			print("Erreur : Le pseudo '", pseudo, "' n'existe pas dans la table Profils.")
			connexion_echouee.emit("Pseudo introuvable")
		http.queue_free()
	)
	var err = http.request(url_query, _get_headers(false), HTTPClient.METHOD_GET)
	if err != OK:
		connexion_echouee.emit("OFFLINE")

func _tentative_connexion_auth(email: String, mdp: String):
	var http = HTTPRequest.new()
	add_child(http)
	http.request_completed.connect(func(result, code, headers, body):
		_on_connexion_reponse(result, code, body)
		http.queue_free()
	)
	var data = JSON.stringify({"email": email, "password": mdp})
	http.request(URL + "/auth/v1/token?grant_type=password", _get_headers(), HTTPClient.METHOD_POST, data)

func _on_inscription_reponse(result, code, body, email: String, pseudo: String):
	if result != HTTPRequest.RESULT_SUCCESS or code != 200:
		var json = JSON.parse_string(body.get_string_from_utf8())
		inscription_echouee.emit(json.get("error_description", "Erreur inconnue"))
		return
	Global.compte_email = email
	Global.compte_pseudo = pseudo
	Global.compte_date_creation = Time.get_datetime_string_from_system()
	est_connecte = true
	inscription_reussie.emit()

func _on_connexion_reponse(result, code, body):
	var res_text = body.get_string_from_utf8()
	var json = JSON.parse_string(res_text)
	
	print("Debug Auth - Code: ", code, " Réponse: ", res_text)
	
	if result != HTTPRequest.RESULT_SUCCESS or code != 200:
		var msg_erreur = "Erreur inconnue"
		if json is Dictionary:
			# Supabase utilise souvent 'error_description' ou simplement 'msg' ou 'error'
			if json.has("error_description"): msg_erreur = json["error_description"]
			elif json.has("error"): msg_erreur = json["error"]
			elif json.has("msg"): msg_erreur = json["msg"]
		connexion_echouee.emit(msg_erreur)
		return
	_token = json.get("access_token", "")
	est_connecte = true
	recuperer_sauvegarde_apres_connexion(Global.compte_pseudo)

func recuperer_sauvegarde_apres_connexion(pseudo: String):
	var http = HTTPRequest.new()
	add_child(http)
	
	http.set_accept_gzip(false)
	
	var pseudo_propre = pseudo.strip_edges()
	
	var clean_token = _token.strip_edges()
	
	var h: Array[String] = [
		"Content-Type: application/json",
		"apikey: " + ANON_KEY,
		"Authorization: Bearer " + clean_token
	]
	if OS.has_feature("web"):
		h.append("Accept-Encoding: identity")
	
	var url = URL + "/rest/v1/Profils?pseudo=eq." + pseudo_propre + "&select=data_save"
	
	http.request_completed.connect(func(result, code, headers, body):
		if result != HTTPRequest.RESULT_SUCCESS:
			print("Erreur de transfert HTTP. Code résultat : ", result)
			connexion_echouee.emit("erreur de réseau (Web)")
			http.queue_free()
			return
		var res_text = body.get_string_from_utf8().strip_edges()
		print("DEBUG WEB - Pseudo utilisé: '", pseudo_propre, "' | Réponse: ", res_text)
		print("RECU DU CLOUD : ", res_text) 
		print("Réponse Save Cloud - Code HTTP: ", code, " | Résultat Godot: ", result)
		
		if code != 200:
			print("ERREUR SERVEUR : ", res_text)
			connexion_reussie.emit()
			http.queue_free()
			return
		
		var json_obj = JSON.new()
		var parse_err = json_obj.parse(res_text)
		
		if parse_err == OK and code == 200:
			var res = json_obj.data
			if res is Array and res.size() > 0:
				var save_cloud_json = res[0].get("data_save", [])
				Global.synchroniser_les_listes(save_cloud_json)
			else:
				Global.synchroniser_les_listes([])
		else:
			print("ERREUR JSON ou SERVEUR : ", parse_err)
			Global.synchroniser_les_listes([])
		http.queue_free()
	)
	var err = http.request(url, PackedStringArray(h), HTTPClient.METHOD_GET)
	if err != OK:
		print("Erreur fatale envoi HTTP")

func envoyer_message_cloud(nom_destinataire: String, message_instance, callback: Callable) -> void:
	var http_cherche = HTTPRequest.new()
	add_child(http_cherche)
	
	var url = URL + "/rest/v1/Profils?liste_noms=cs.%7B\"" + nom_destinataire.uri_encode() + "\"%7D&select=id,data_save"
	
	http_cherche.request_completed.connect(func(result, code, headers, body):
		var res_text = body.get_string_from_utf8()
		var res = JSON.parse_string(res_text)
		
		if code == 200 and res is Array and res.size() > 0:
			var profil_destinataire = res[0]
			var dest_id = profil_destinataire.get("id")
			var dest_data_save = profil_destinataire.get("data_save", [])
			
			if dest_data_save is Array and dest_data_save.size() > 0:
				var perso_trouve = false
				for data_perso in dest_data_save:
					if data_perso.get("nom") == nom_destinataire:
						if not data_perso.has("messages") or not (data_perso["messages"] is Array):
							data_perso["messages"] = []
						var dictionnaire_msg = message_instance.to_dict()
						dictionnaire_msg["type"] = "recu"
						dictionnaire_msg["lu"] = false
						
						data_perso["messages"].append(dictionnaire_msg)
						perso_trouve = true
						break
				if perso_trouve:
					_sauvegarder_message_chez_destinataire(dest_id, dest_data_save)
					callback.call(true)
				else:
					print("Erreur : Le personnage est introuvable dans data_save.")
					callback.call(false)
			else:
				print("Erreur : Le destinataire n'a pas de data_save.")
				callback.call(false)
		else:
			print("Erreur : Aucun joueur ne possède le personnage : '", nom_destinataire, "'")
			callback.call(false)
		http_cherche.queue_free()
	)
	http_cherche.request(url, _get_headers(true), HTTPClient.METHOD_GET)

func _sauvegarder_message_chez_destinataire(id_compte: String, nouvelle_data_save: Array):
	var http_update = HTTPRequest.new()
	add_child(http_update)
	
	var url = URL + "/rest/v1/Profils?id=eq." + id_compte
	var body = JSON.stringify({"data_save": nouvelle_data_save})
	
	http_update.request_completed.connect(func(result, code, headers, body):
		if code == 200 or code == 204:
			print("Message déposé chez le destinataire !")
		else:
			print("Erreur lors du dépôt : ", body.get_string_from_utf8())
		http_update.queue_free()
	)
	var h = _get_headers(true)
	h.append("Prefer: return=minimal")
	http_update.request(url, h, HTTPClient.METHOD_PATCH, body)

func verifier_nom_personnage_unique(nom_propose: String, callback: Callable) -> void:
	var http = HTTPRequest.new()
	add_child(http)
	
	var url = URL + "/rest/v1/Profils?liste_noms=cs.%7B\"" + nom_propose.uri_encode() + "\"%7D&select=pseudo"
	
	http.request_completed.connect(func(result, code, headers, body):
		var res_text = body.get_string_from_utf8()
		var res = JSON.parse_string(res_text)
		
		if code == 200 and res is Array:
			if res.size() > 0:
				print("Sécurité : Le nom '", nom_propose, "' est déjà pris.")
				callback.call(false)
			else:
				print("Sécurité : Le nom '", nom_propose, "' est libre.")
				callback.call(true)
		else:
			print("Erreur lors de la vérification du nom : ", res_text)
			callback.call(false)
		http.queue_free()
	)
	http.request(url, _get_headers(false), HTTPClient.METHOD_GET)

func rafraichir_sauvegarde_cloud(callback: Callable) -> void:
	var pseudo_propre = Global.compte_pseudo.strip_edges()
	if pseudo_propre == "":
		callback.call(false)
		return
	
	var http = HTTPRequest.new()
	add_child(http)
	http.set_accept_gzip(false)
	
	var url = URL + "/rest/v1/Profils?pseudo=eq." + pseudo_propre + "&select=data_save"
	
	http.request_completed.connect(func(result, code, headers, body):
		if code == 200:
			var res = JSON.parse_string(body.get_string_from_utf8())
			if res is Array and res.size() > 0:
				var save_cloud_json = res[0].get("data_save", [])
				
				Global.synchroniser_les_listes(save_cloud_json)
				
				print("Messages et données rafraîchis depuis le Cloud avec succès.")
				callback.call(true)
			else:
				callback.call(false)
		else:
			print("Erreur lors du rafraîchissement Cloud : ", code)
			callback.call(false)
		http.queue_free()
	)
	http.request(url, _get_headers(true), HTTPClient.METHOD_GET)

extends Node

static var instance: SaveManager

const SAVE_DIR = "user://saves/"

const LOGIN_DATA_PATH = "user://login_info.save"

func _ready():
	if instance != null:
		queue_free()
		return
	instance = self
	# Crée le dossier de saves si il n'existe pas
	if not DirAccess.dir_exists_absolute(SAVE_DIR):
		var err = DirAccess.make_dir_recursive_absolute(SAVE_DIR)
		if err != OK:
			print("Erreur critique : Impossible de créer le dossier de save sur Android")

func sauvegarder():
	if not Global.personnage_actif: return
	
	Global.personnage_actif.derniere_maj = Time.get_unix_time_from_system()
	
	# 1. Sauvegarde locale (sur le PC)
	var pseudo_f = Global.compte_pseudo.to_lower().strip_edges()
	var chemin = SAVE_DIR + pseudo_f + "_" + Global.personnage_actif.nom + ".save"
	var fichier = FileAccess.open(chemin, FileAccess.WRITE)
	if not fichier: return
	fichier.store_var(Global.personnage_actif.to_dict())
	fichier.close()
	
	# 2. Sauvegarde Cloud (sur Supabase)
	if SupabaseManager and SupabaseManager.est_connecte:
		synchroniser_au_serveur()

func charger(pseudo: String, nom_perso: String) -> Personnage:
	var chemin = SAVE_DIR + pseudo.to_lower().strip_edges() + "_" + nom_perso + ".save"
	if not FileAccess.file_exists(chemin): return null
	var fichier = FileAccess.open(chemin, FileAccess.READ)
	if not fichier: return null
	var data = fichier.get_var()
	fichier.close()
	return Personnage.from_dict(data)

func sauvegarder_compte():
	var chemin = SAVE_DIR + Global.compte_pseudo + ".save"
	var fichier = FileAccess.open(chemin, FileAccess.WRITE)
	if not fichier: return
	var data = {
		"email": Global.compte_email,
		"pseudo": Global.compte_pseudo,
		"date_creation": Global.compte_date_creation,
		"temps_connexion": Global.compte_temps_de_connexion,
		"personnages": Global.personnages.map(func(p): return p.nom)
	}
	fichier.store_var(data)
	fichier.close()

func sauvegarder_identifiants(indentifiant: String, mdp: String):
	if not DirAccess.dir_exists_absolute("user://"):
		return
	var fichier = FileAccess.open(LOGIN_DATA_PATH, FileAccess.WRITE)
	if fichier:
		var data = {"id": indentifiant, "pass": mdp}
		fichier.store_var(data)
		fichier.close()

func charger_identifiants() -> Dictionary:
	if FileAccess.file_exists(LOGIN_DATA_PATH):
		var fichier = FileAccess.open(LOGIN_DATA_PATH, FileAccess.READ)
		var data = fichier.get_var()
		fichier.close()
		return data
	return {}

func synchroniser_au_serveur():
	if Global.compte_pseudo == "" or Global.personnages.is_empty(): return
	
	# On transforme TOUTE la liste des personnages en JSON
	var liste_donnees = []
	var liste_noms_persos = []
	for p in Global.personnages:
		# On transforme le personnage en dictionnaire (JSON)
		liste_donnees.append(p.to_dict())
		liste_noms_persos.append(p.nom)
	
	var nom_actif = Global.personnage_actif.nom if Global.personnage_actif else ""
	
	var http = HTTPRequest.new()
	add_child(http)
	
	# On cible la ligne du profil correspondant au pseudo du joueur
	var url = SupabaseManager.URL + "/rest/v1/Profils?pseudo=eq." + Global.compte_pseudo
	# On envoie la liste complète au lieu d'un seul perso
	var body = JSON.stringify({
		"data_save": liste_donnees,
		"perso_actif": nom_actif,
		"liste_noms": liste_noms_persos
	})
	
	var headers = SupabaseManager._get_headers()
	# "Prefer: return=minimal" est une astuce pour aller plus vite
	headers.append("Prefer: return=minimal")
	
	http.request(url, headers, HTTPClient.METHOD_PATCH, body)

func charger_tous_les_persos_locaux(pseudo_compte: String) -> Array[Personnage]:
	var liste_trouvee: Array[Personnage] = []
	
	if not DirAccess.dir_exists_absolute(SAVE_DIR):
		print("not DirAccess.dir_exists_absolute(SAVE_DIR)")
		DirAccess.make_dir_recursive_absolute(SAVE_DIR)
		return liste_trouvee # Retourne une liste vide proprement
	
	# 1. On ouvre le dossier de sauvegarde
	var dir = DirAccess.open(SAVE_DIR)
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		
		print("--- SCAN DU DOSSIER SAVES ---")
		
		# 2. On boucle sur tous les fichiers du dossier
		print("DEBUG ANDROID : Je cherche des fichiers commençant par : ", pseudo_compte + "_")
		while file_name != "":
			if not dir.current_is_dir():
				print("Analyse du fichier : '", file_name, "'") # On entoure de ' ' pour voir les espaces
				if file_name.ends_with(".save") and file_name.begins_with(pseudo_compte + "_"):
					print("MATCH TROUVÉ ! Tentative de lecture de : ", file_name)
					# On utilise ta fonction _charger_direct() déjà existante pour récupérer l'objet
					var p = _charger_direct(SAVE_DIR + file_name)
					if p:
						liste_trouvee.append(p)
						print("Perso local trouvé : ", file_name)
			# On passe au fichier suivant
			file_name = dir.get_next()
		dir.list_dir_end()
		print("TOTAL PERSOS CHARGÉS : ", liste_trouvee.size())
	else:
		print("Erreur : Impossible d'accéder au dossier de sauvegarde ", SAVE_DIR)
	return liste_trouvee

func _charger_direct(chemin: String) -> Personnage:
	if not FileAccess.file_exists(chemin):
		print("ERREUR CHARGEMENT : Le fichier n'existe plus au moment de l'ouverture.")
		return null
	var fichier = FileAccess.open(chemin, FileAccess.READ)
	if not fichier:
		print("ERREUR CHARGEMENT : Impossible d'ouvrir le fichier (Permission ?). Code erreur : ", FileAccess.get_open_error())
		return null
	var data = fichier.get_var()
	if data == null:
		print("ERREUR CHARGEMENT : get_var() a retourné null pour ", chemin)
		return null
	if data is Dictionary:
		return Personnage.from_dict(data)
	print("ERREUR CHARGEMENT : Les données ne sont pas un dictionnaire.")
	return null

extends Node

signal personnages_prets

# ======================================================
# --- SIGNAUX GLOBAUX DU JEU ---
# ======================================================
signal starter_recupere
signal objet_recupere(nom_objet: String)
signal quete_completee(nom_quete: String)
signal declencher_evenement(nom_evenement: String)
signal equipe_changee()

func lancer_evenement(nom_evenement: String):
	nom_evenement = nom_evenement.strip_edges().to_lower()
	print("📢 [Global] Événement intercepté : ", nom_evenement)
	declencher_evenement.emit(nom_evenement)

# ======================================================
# --- COMPTE ---
# ======================================================
var compte_email: String = ""
var compte_pseudo: String = ""
var compte_mdp: String = ""
var compte_date_creation: String = _get_date_actuelle()
var compte_temps_de_connexion: float = 0.0
var compte_en_ligne: bool = false
var equipe_objets: Array[PokemonInstance] = []
var personnages: Array[Personnage] = []
var personnage_actif: Personnage = null:
	set(valeur):
		personnage_actif = valeur
		if personnage_actif:
			equipe_objets.clear()
			for d_poke in personnage_actif.equipe:
				equipe_objets.append(PokemonInstance.from_dict(d_poke))
			if has_node("/root/SoundManager"):
				var sm = get_node("/root/SoundManager")
				sm.volume_actuel_bgm = personnage_actif.volume_bgm
				sm.volume_actuel_sfx = personnage_actif.volume_sfx
				sm.changer_volume_bgm(sm.volume_actuel_bgm)
				sm.changer_volume_sfx(sm.volume_actuel_sfx)
			print("💾 [Global] Personnage actif défini : ", personnage_actif.nom)
			print("🔊 Volumes appliqués : BGM ", personnage_actif.volume_bgm, "% | SFX ", personnage_actif.volume_sfx, "%")
var est_pret: bool = false
var map_actuelle_donnees: DonneesMap

# ======================================================
# MEMOIRE PERSISTANTE DU JEU
# ======================================================
# Dictionnaire central depuis n'importe quel script
# Exemples de clés : "starter_recupere", "mere_a_parle", "rival_parti"
var joueur_nom: String:
	get: return personnage_actif.nom if personnage_actif else ""
var joueur_genre: String: # "garcon" ou "fille"
	get: return personnage_actif.genre if personnage_actif else ""
var messages: Array:
	get: return personnage_actif.messages if personnage_actif else []
var etat_jeu: Dictionary:
	get: return personnage_actif.etat_jeu if personnage_actif else {}
var volume_sfx: float:
	get: return personnage_actif.volume_sfx if personnage_actif else 100.0
var volume_bgm: float:
	get: return personnage_actif.volume_bgm if personnage_actif else 100.0
var inventaire: Dictionary:
	get: return personnage_actif.inventaire if personnage_actif else {}
var save_pnjs: Dictionary:
	get: return personnage_actif.save_pnjs if personnage_actif else {}
var argent: int:
	get: return personnage_actif.argent if personnage_actif else 0
var rival_nom: String:
	get: return personnage_actif.rival_nom if personnage_actif else ""
var rival_genre: String:
	get: return personnage_actif.rival_genre if personnage_actif else ""

var _donnees_combat_sauvage: Dictionary = {}
var dernier_lieu_visite: String = ""
var derniere_pos_joueur: Vector2 = Vector2.ZERO

var id_poke_choisi: int = 0

func _process(delta):
	if compte_en_ligne:
		compte_temps_de_connexion += delta

func _get_date_actuelle():
	var datetime = Time.get_datetime_dict_from_system()
	return "%02d/%02d/%04d %02dh%02dmin%02ds" % [datetime.day, datetime.month, datetime.year, datetime.hour, datetime.minute, datetime.second]

# ======================================================
# --- METHODES MESSAGES ---
# ======================================================
func ajouter_message(msg: Message):
	if not personnage_actif: return
	personnage_actif.messages.append(msg)
	SaveManager.sauvegarder()

func get_messages_recus() -> Array:
	if not personnage_actif: return []
	return personnage_actif.messages.filter(func(m): return m.type == "recu")

func get_messages_envoyes() -> Array:
	if not personnage_actif: return []
	return personnage_actif.messages.filter(func(m): return m.type == "envoye")

# ======================================================
# --- METHODES ETAT ---
# ======================================================
func get_etat(cle: String, valeur_defaut = false):
	# Retourne la valeur de la clé, ou valeur_defaut si elle n'existe pas encore
	if not personnage_actif: return valeur_defaut
	return personnage_actif.etat_jeu.get(cle, valeur_defaut)
	
func set_etat(cle: String, valeur):
	# Ecrit une valeur dans la memoire du jeu
	if not personnage_actif: return
	personnage_actif.etat_jeu[cle] = valeur
	SaveManager.sauvegarder()
	print("💾 [GLOBAL] Variable '", cle, "' mise à jour : ", valeur)

# ======================================================
# --- METHODES OBJETS ---
# ======================================================
func ajouter_objet(resource_objet: ItemData, quantite: int = 1):
	if not personnage_actif: return
	var id_objet = resource_objet.resource_path
	if personnage_actif.inventaire.has(id_objet):
		personnage_actif.inventaire[id_objet] += quantite
	else:
		personnage_actif.inventaire[id_objet] = quantite
	print("🎒 Inventaire : Ajout de ", quantite, "x ", id_objet)
	objet_recupere.emit(id_objet)
	SaveManager.sauvegarder()
	if InterfaceInventaire.instance:
		InterfaceInventaire.instance.afficher_poches_inventaires(InterfaceInventaire.instance.type_actuel_filtre)
		InterfaceInventaire.instance._on_objet_selectionne(resource_objet, get_quantite_objet(resource_objet))
	if InterfaceInventaireCombat.instance:
		InterfaceInventaireCombat.instance.afficher_poches_inventaires(InterfaceInventaireCombat.instance.type_actuel_filtre)
		InterfaceInventaireCombat.instance._on_objet_selectionne(resource_objet, get_quantite_objet(resource_objet))

func retirer_objet(resource_objet: ItemData, quantite: int = 1) -> bool:
	if not personnage_actif: return false
	var id_objet = resource_objet.resource_path
	print("id objet : ", id_objet)
	print("iventaire : ", personnage_actif.inventaire)
	if personnage_actif.inventaire.has(id_objet):
		print("a id objet")
		if personnage_actif.inventaire[id_objet] >= quantite:
			personnage_actif.inventaire[id_objet] -= quantite
			if personnage_actif.inventaire[id_objet] <= 0:
				personnage_actif.inventaire.erase(id_objet)
			print("🎒 Inventaire : Retrait de ", quantite, "x ", id_objet)
			SaveManager.sauvegarder()
			if InterfaceInventaire.instance:
				InterfaceInventaire.instance.afficher_poches_inventaires(InterfaceInventaire.instance.type_actuel_filtre)
				InterfaceInventaire.instance._on_objet_selectionne(resource_objet, get_quantite_objet(resource_objet))
			if InterfaceInventaireCombat.instance:
				InterfaceInventaireCombat.instance.afficher_poches_inventaires(InterfaceInventaireCombat.instance.type_actuel_filtre)
				InterfaceInventaireCombat.instance._on_objet_selectionne(resource_objet, get_quantite_objet(resource_objet))
			return true
		else:
			print("⚠️ Inventaire : Pas assez d'objets pour en retirer ", quantite)
			return false
	return false

func get_quantite_objet(resource_objet: ItemData) -> int:
	if not personnage_actif: return false
	var id_objet = resource_objet.resource_path
	if personnage_actif.inventaire.has(id_objet):
		return personnage_actif.inventaire[id_objet]
	return 0

# ======================================================
# --- METHODES ARGENT ---
# ======================================================
func ajouter_argent(montant: int) -> void:
	if personnage_actif:
		personnage_actif.argent += montant
		SaveManager.sauvegarder()
		print("💰 Argent ajouté : +", montant, " | Total : ", personnage_actif.argent, " P$")

func retirer_argent(montant: int) -> bool:
	if personnage_actif:
		if personnage_actif.argent >= montant:
			personnage_actif.argent -= montant
			SaveManager.sauvegarder()
			print("💸 Argent retiré : -", montant, " | Total : ", personnage_actif.argent, " P$")
		else:
			print("❌ Pas assez d'argent ! (Requis: ", montant, " P$ | Possédé: ", personnage_actif.argent, " P$)")
			return false
	return false

func get_quantite_argent() -> int:
	if not personnage_actif: return false
	return personnage_actif.argent

# ======================================================
# --- METHODES POKEMONS ---
# ======================================================
func recevoir_pokemon(poke: PokemonInstance):
	if equipe_objets.size() < 6:
		poke.lieu_stockage = PokemonInstance.EmplacementType.EQUIPE
		poke.index_slot = equipe_objets.size()
		equipe_objets.append(poke)
		print("✅ ", poke.nom, " ajouté à l'équipe.")
		actualiser_la_sauvegarde_pokemon()
	else:
		var succes = _stocker_dans_premier_slot_libre(poke)
		if succes:
			SaveManager.sauvegarder()
		else:
			print("📦 Équipe pleine, ", poke.nom, " envoyé au PC.")

func _stocker_dans_premier_slot_libre(poke: PokemonInstance) -> bool:
	for b in range(personnage_actif.pc_boites.size()):
		for s in range(personnage_actif.pc_boites[b].size):
			if personnage_actif.pc_boites[b][s] == null:
				poke.lieu_stockage = PokemonInstance.EmplacementType.PC
				poke.index_boite = b
				poke.index_slot = s
				personnage_actif.pc_boites[b][s] = poke.to_dict()
				print("📦 ", poke.nom, " rangé dans Boîte ", b + 1, ", Slot ", s + 1)
				return true
	return false # Aucune place trouvée dans tout le PC

func actualiser_la_sauvegarde_pokemon():
	if not personnage_actif: return
	personnage_actif.equipe.clear()
	for p_obj in equipe_objets:
		personnage_actif.equipe.append(p_obj.to_dict())
	SaveManager.instance.sauvegarder()

func permuter_pokemon_equipe(a: int, b: int):
	if a >= equipe_objets.size() or b>= equipe_objets.size(): return
	var temp = equipe_objets[a]
	equipe_objets[a] = equipe_objets[b]
	equipe_objets[b] = temp
	equipe_objets[a].index_slot = a
	equipe_objets[b].index_slot = b
	actualiser_la_sauvegarde_pokemon()
	equipe_changee.emit() # [+] Pour le Pokémon Suiveur !

func preparer_combat_sauvage(espece: PokemonEspece, niveau: int, pos_joueur: Vector2):
	_donnees_combat_sauvage = { "espece": espece, "niveau": niveau}
	if get_tree().current_scene.nom_lieu:
		dernier_lieu_visite = get_tree().current_scene.scene_file_path
		derniere_pos_joueur = pos_joueur
		print(dernier_lieu_visite)
		print(derniere_pos_joueur)

func get_donnees_combat_sauvage() -> Dictionary:
	var d = _donnees_combat_sauvage
	_donnees_combat_sauvage = {}
	return d

func charger_donnees_map(res_map: DonneesMap):
	map_actuelle_donnees = res_map
	if map_actuelle_donnees.musique_bgm:
		SoundManager.play_bgm(map_actuelle_donnees.musique_bgm)
	BattleManager.environnement_actuel = map_actuelle_donnees.type_environnement

# Cette fonction va décider quelle est la meilleure liste de personnages
func synchroniser_les_listes(liste_cloud_json: Array):
	print("Début de la synchronisation...")
	
	# Sécurité si le pseudo est vide
	if compte_pseudo == "":
		print("Erreur: pseudo vide dans Global")
		est_pret = true
		SupabaseManager.connexion_reussie.emit()
		return
	
	# 1. On transforme le JSON du Cloud en objets Personnages
	var personnages_cloud: Array[Personnage] = []
	for d in liste_cloud_json:
		personnages_cloud.append(Personnage.from_dict(d))
	
	print("Persos trouvés sur le Cloud : ", personnages_cloud.size())
	
	# 2. On récupère TOUS les fichiers de personnages sur l'appareil (via SaveManager)
	var personnages_locaux: Array[Personnage] = SaveManager.charger_tous_les_persos_locaux(compte_pseudo)
	
	print("Persos trouvés sur l'appareil : ", personnages_locaux.size())
	
	# 3. COMPARAISON (Le coeur du système)
	# On commence par mettre tous les persos du Cloud dans la liste finale
	var liste_finale: Array[Personnage] = []
	liste_finale.assign(personnages_cloud)
	
	for p_local in personnages_locaux:
		var trouve = false
		for i in range(liste_finale.size()):
			if liste_finale[i].nom == p_local.nom:
				trouve = true
				# SI LE LOCAL EST PLUS RÉCENT : On remplace le Cloud par le Local
				if p_local.derniere_maj > liste_finale[i].derniere_maj:
					print("Sync: ", p_local.nom, " local est plus récent.")
					liste_finale[i] = p_local
				liste_finale[i].derniere_maj = Time.get_unix_time_from_system()
				break
		# Si le perso local n'est pas du tout sur le Cloud (créé hors-ligne)
		if not trouve:
			print("Sync: ", p_local.nom, " n'existe que sur l'appareil. Ajout.")
			p_local.derniere_maj = Time.get_unix_time_from_system()
			liste_finale.append(p_local)
	self.personnages = liste_finale
	print("SYNCHRO FINIE. Total : ", self.personnages.size())
	for p in self.personnages:
		# On simule une sauvegarde pour chaque perso pour créer les fichiers .save
		_forcer_sauvegarde_locale_initiale(p)
	est_pret = true
	personnages_prets.emit()
	SupabaseManager.connexion_reussie.emit()
	SaveManager.synchroniser_au_serveur()

func charger_hors_ligne():
	est_pret = false
	print("Chargement en mode hors-ligne...")
	if compte_pseudo == "":
		print("Erreur : Pseudo vide")
		return
	
	var liste_temp: Array[Personnage] = []
	
	# On récupère juste ce qu'il y a sur le téléphone
	var trouves = SaveManager.charger_tous_les_persos_locaux(compte_pseudo)
	
	if trouves is Array:
		liste_temp.assign(trouves)
	
	self.personnages = liste_temp
	print("Persos locaux chargés : ", self.personnages.size())
	
	# On prévient l'UI que c'est bon
	# (On utilise le même signal que pour Supabase pour que liste_personnage.gd réagisse)
	# On émet le signal manuellement pour changer de scène
	est_pret = true
	personnages_prets.emit()
	SupabaseManager.connexion_reussie.emit()

func _forcer_sauvegarde_locale_initiale(p: Personnage):
	var pseudo_f = compte_pseudo.strip_edges()
	var chemin = SaveManager.SAVE_DIR + pseudo_f + "_" + p.nom + ".save"
	
	var fichier = FileAccess.open(chemin, FileAccess.WRITE)
	if fichier:
		fichier.store_var(p.to_dict())
		fichier.close()
		print("Cache local créé pour : ", p.nom)

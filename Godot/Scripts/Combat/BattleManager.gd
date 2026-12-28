extends Node

# --- ÉTATS DU COMBAT ---
enum BattleState { START, WAITING_FOR_INPUT, ACTION_PHASE, CHECK_KO, END }

const TABLE_TYPES = {
	PokemonEspece.PokemonType.NORMAL: {
		PokemonEspece.PokemonType.ACIER: 0.5,
		PokemonEspece.PokemonType.ROCHE: 0.5,
		PokemonEspece.PokemonType.SPECTRE: 0
	},
	PokemonEspece.PokemonType.FEU: {
		PokemonEspece.PokemonType.ACIER: 2.0,
		PokemonEspece.PokemonType.GLACE: 2.0,
		PokemonEspece.PokemonType.INSECTE: 2.0,
		PokemonEspece.PokemonType.PLANTE: 2.0,
		PokemonEspece.PokemonType.DRAGON: 0.5,
		PokemonEspece.PokemonType.EAU: 0.5,
		PokemonEspece.PokemonType.FEU: 0.5,
		PokemonEspece.PokemonType.ROCHE: 0.5
	},
	PokemonEspece.PokemonType.EAU: {
		PokemonEspece.PokemonType.FEU: 2.0,
		PokemonEspece.PokemonType.ROCHE: 2.0,
		PokemonEspece.PokemonType.SOL: 2.0,
		PokemonEspece.PokemonType.DRAGON: 0.5,
		PokemonEspece.PokemonType.EAU: 0.5,
		PokemonEspece.PokemonType.PLANTE: 0.5
	},
	PokemonEspece.PokemonType.PLANTE: {
		PokemonEspece.PokemonType.EAU: 2.0,
		PokemonEspece.PokemonType.ROCHE: 2.0,
		PokemonEspece.PokemonType.SOL: 2.0,
		PokemonEspece.PokemonType.ACIER: 0.5,
		PokemonEspece.PokemonType.DRAGON: 0.5,
		PokemonEspece.PokemonType.FEU: 0.5,
		PokemonEspece.PokemonType.INSECTE: 0.5,
		PokemonEspece.PokemonType.PLANTE: 0.5,
		PokemonEspece.PokemonType.POISON: 0.5,
		PokemonEspece.PokemonType.VOL: 0.5
	},
	PokemonEspece.PokemonType.ELECTRIK: {
		PokemonEspece.PokemonType.EAU: 2.0,
		PokemonEspece.PokemonType.VOL: 2.0,
		PokemonEspece.PokemonType.DRAGON: 0.5,
		PokemonEspece.PokemonType.ELECTRIK: 0.5,
		PokemonEspece.PokemonType.PLANTE: 0.5,
		PokemonEspece.PokemonType.SOL: 0
	},
	PokemonEspece.PokemonType.GLACE: {
		PokemonEspece.PokemonType.DRAGON: 2.0,
		PokemonEspece.PokemonType.PLANTE: 2.0,
		PokemonEspece.PokemonType.SOL: 2.0,
		PokemonEspece.PokemonType.VOL: 2.0,
		PokemonEspece.PokemonType.ACIER: 0.5,
		PokemonEspece.PokemonType.EAU: 0.5,
		PokemonEspece.PokemonType.FEU: 0.5,
		PokemonEspece.PokemonType.GLACE: 0.5
	},
	PokemonEspece.PokemonType.COMBAT: {
		PokemonEspece.PokemonType.ACIER: 2.0,
		PokemonEspece.PokemonType.GLACE: 2.0,
		PokemonEspece.PokemonType.NORMAL: 2.0,
		PokemonEspece.PokemonType.ROCHE: 2.0,
		PokemonEspece.PokemonType.TENEBRES: 2.0,
		PokemonEspece.PokemonType.FEE: 0.5,
		PokemonEspece.PokemonType.INSECTE: 0.5,
		PokemonEspece.PokemonType.POISON: 0.5,
		PokemonEspece.PokemonType.PSY: 0.5,
		PokemonEspece.PokemonType.VOL: 0.5,
		PokemonEspece.PokemonType.SPECTRE: 0
	},
	PokemonEspece.PokemonType.POISON: {
		PokemonEspece.PokemonType.FEE: 2.0,
		PokemonEspece.PokemonType.PLANTE: 2.0,
		PokemonEspece.PokemonType.POISON: 0.5,
		PokemonEspece.PokemonType.ROCHE: 0.5,
		PokemonEspece.PokemonType.SOL: 0.5,
		PokemonEspece.PokemonType.SPECTRE: 0.5,
		PokemonEspece.PokemonType.ACIER: 0
	},
	PokemonEspece.PokemonType.SOL: {
		PokemonEspece.PokemonType.ACIER: 2.0,
		PokemonEspece.PokemonType.ELECTRIK: 2.0,
		PokemonEspece.PokemonType.FEU: 2.0,
		PokemonEspece.PokemonType.POISON: 2.0,
		PokemonEspece.PokemonType.ROCHE: 2.0,
		PokemonEspece.PokemonType.INSECTE: 0.5,
		PokemonEspece.PokemonType.PLANTE: 0.5,
		PokemonEspece.PokemonType.VOL: 0
	},
	PokemonEspece.PokemonType.VOL: {
		PokemonEspece.PokemonType.COMBAT: 2.0,
		PokemonEspece.PokemonType.INSECTE: 2.0,
		PokemonEspece.PokemonType.PLANTE: 2.0,
		PokemonEspece.PokemonType.ACIER: 0.5,
		PokemonEspece.PokemonType.ELECTRIK: 0.5,
		PokemonEspece.PokemonType.ROCHE: 0.5
	},
	PokemonEspece.PokemonType.PSY: {
		PokemonEspece.PokemonType.COMBAT: 2.0,
		PokemonEspece.PokemonType.POISON: 2.0,
		PokemonEspece.PokemonType.ACIER: 0.5,
		PokemonEspece.PokemonType.PSY: 0.5,
		PokemonEspece.PokemonType.TENEBRES: 0
	},
	PokemonEspece.PokemonType.INSECTE: {
		PokemonEspece.PokemonType.PLANTE: 2.0,
		PokemonEspece.PokemonType.PSY: 2.0,
		PokemonEspece.PokemonType.TENEBRES: 2.0,
		PokemonEspece.PokemonType.ACIER: 0.5,
		PokemonEspece.PokemonType.COMBAT: 0.5,
		PokemonEspece.PokemonType.FEE: 0.5,
		PokemonEspece.PokemonType.FEU: 0.5,
		PokemonEspece.PokemonType.POISON: 0.5,
		PokemonEspece.PokemonType.SPECTRE: 0.5,
		PokemonEspece.PokemonType.VOL: 0.5
	},
	PokemonEspece.PokemonType.ROCHE: {
		PokemonEspece.PokemonType.FEU: 2.0,
		PokemonEspece.PokemonType.GLACE: 2.0,
		PokemonEspece.PokemonType.INSECTE: 2.0,
		PokemonEspece.PokemonType.VOL: 2.0,
		PokemonEspece.PokemonType.ACIER: 0.5,
		PokemonEspece.PokemonType.COMBAT: 0.5,
		PokemonEspece.PokemonType.SOL: 0.5
	},
	PokemonEspece.PokemonType.SPECTRE: {
		PokemonEspece.PokemonType.PSY: 2.0,
		PokemonEspece.PokemonType.SPECTRE: 2.0,
		PokemonEspece.PokemonType.TENEBRES: 0.5,
		PokemonEspece.PokemonType.NORMAL: 0
	},
	PokemonEspece.PokemonType.DRAGON: {
		PokemonEspece.PokemonType.DRAGON: 2.0,
		PokemonEspece.PokemonType.ACIER: 0.5,
		PokemonEspece.PokemonType.FEE: 0
	},
	PokemonEspece.PokemonType.TENEBRES: {
		PokemonEspece.PokemonType.PSY: 2.0,
		PokemonEspece.PokemonType.SPECTRE: 2.0,
		PokemonEspece.PokemonType.COMBAT: 0.5,
		PokemonEspece.PokemonType.FEE: 0.5,
		PokemonEspece.PokemonType.TENEBRES: 0.5
	},
	PokemonEspece.PokemonType.ACIER: {
		PokemonEspece.PokemonType.FEE: 2.0,
		PokemonEspece.PokemonType.GLACE: 2.0,
		PokemonEspece.PokemonType.ROCHE: 2.0,
		PokemonEspece.PokemonType.ACIER: 0.5,
		PokemonEspece.PokemonType.EAU: 0.5,
		PokemonEspece.PokemonType.ELECTRIK: 0.5,
		PokemonEspece.PokemonType.FEU: 0.5
	},
	PokemonEspece.PokemonType.FEE: {
		PokemonEspece.PokemonType.COMBAT: 2.0,
		PokemonEspece.PokemonType.DRAGON: 2.0,
		PokemonEspece.PokemonType.TENEBRES: 2.0,
		PokemonEspece.PokemonType.ACIER: 0.5,
		PokemonEspece.PokemonType.FEU: 0.5,
		PokemonEspece.PokemonType.POISON: 0.5
	}
}

var etat_actuel = BattleState.START

# --- DONNÉES DU DUEL ---
var camp_joueur: Array[PokemonInstance] = []
var camp_ennemi: Array[PokemonInstance] = []

var meteo_actuelle: String = "NORMAL"
var nb_tours_meteo: int = 0
var terrain_actuel: String = "NORMAL"
var nb_tours_terrain: int = 0
var environnement_actuel: String = "HAUTES_HERBES_FLEURS_ROUTE"

var effets_camp_joueur: Dictionary = {"mur_lumiere": 0, "protection": 0, "rune_protect": 0}
var effets_camp_ennemi: Dictionary = {"mur_lumiere": 0, "protection": 0, "rune_protect": 0}

var capacites_utilisees_ce_tour: Array[String] = []
var aires_utilisees_ce_tour: Dictionary = {}

var nb_tentatives_fuite: int = 0

# ======================================================
# --- LOGIQUE DE TOUR ---
# ======================================================
class BattleAction:
	var lanceur: PokemonInstance
	var cible_principale: PokemonInstance
	var type_action: String # "ATTAQUE", "OBJET", "SWITCH", "FUITE"
	var ressource # CapaciteData ou ItemData
	var priorite_finale: int = 0

func lancer_le_tour(actions_choisies: Array[BattleAction]):
	etat_actuel = BattleState.ACTION_PHASE
	for act in actions_choisies:
		if act.type_action == "ATTAQUE": act.priorite_finale = _calculer_prio_attaque(act)
	actions_choisies.sort_custom(_trier_les_actions)
	for a in actions_choisies:
		print("📋 Ordre de tour -> ", a.lanceur.nom, " | Action: ", a.type_action, " | Prio: ", a.priorite_finale)
	for action in actions_choisies:
		if action.lanceur.pv_actuels <= 0: continue # [!] Sécurité KO
		if etat_actuel == BattleState.END: return
		match action.type_action:
			"FUITE": await _tenter_fuite(action.lanceur)
			"OBJET": await _utiliser_objet_en_combat(action.cible_principale, action.ressource)
			"SWITCH": await _gerer_switch(action.lanceur, action.ressource)
			"ATTAQUE": await _executer_attaque_complete(action.lanceur, action.cible_principale, action.ressource)
		# 3. Vérification KO après chaque attaque
		await _verifier_morts_sur_le_terrain()
		if etat_actuel == BattleState.END: return
	await _traiter_fin_de_tour()
	etat_actuel = BattleState.WAITING_FOR_INPUT

func _traiter_fin_de_tour():
	for p in camp_joueur + camp_ennemi:
		p.reset_de_fin_de_tour()
	capacites_utilisees_ce_tour.clear()
	aires_utilisees_ce_tour.clear()
	nb_tours_meteo -= 1
	if nb_tours_meteo <= 0:
		meteo_actuelle = "NORMAL"
		nb_tours_meteo = 0
	await gerer_statuts()
	await gerer_terrains()

func gerer_statuts():
	if not SceneCombat.instance: return
	var poke_joueur: PokemonInstance = SceneCombat.instance.poke_joueur
	var poke_adverse: PokemonInstance = SceneCombat.instance.poke_adverse
	if not poke_adverse or not poke_joueur: return
	var pokes: Array[PokemonInstance] = [poke_joueur, poke_adverse]
	for poke in pokes:
		if poke.statut == CapaciteData.StatutMajeur.SOMMEIL:
			poke.nb_tours_statut += 1
			if poke.nb_tours_statut == 2:
				var tirage = randi_range(1, 3)
				if tirage == 1:
					poke.nb_tours_statut = 0
					poke.statut = CapaciteData.StatutMajeur.AUCUN
					await SceneCombat.instance.afficher_message_combat(poke.nom + " " + _get_camp(poke) + " n'est plus endormi !")
			if poke.nb_tours_statut == 3:
				poke.nb_tours_statut = 0
				poke.statut = CapaciteData.StatutMajeur.AUCUN
				print(poke.nom, " n'est plus endormi !")
				await SceneCombat.instance.afficher_message_combat(poke.nom + " " + _get_camp(poke) + " n'est plus endormi !")
		elif poke.statut == CapaciteData.StatutMajeur.GEL:
			poke.nb_tours_statut += 1
			var tirage = randi_range(1, 4)
			if tirage == 1:
				poke.nb_tours_statut = 0
				poke.statut = CapaciteData.StatutMajeur.AUCUN
				await SceneCombat.instance.afficher_message_combat(poke.nom + " " + _get_camp(poke) + " n'est plus gelé !")
			if poke.nb_tours_statut == 3:
				poke.nb_tours_statut = 0
				poke.statut = CapaciteData.StatutMajeur.AUCUN
				print(poke.nom, " n'est plus gelé !")
				await SceneCombat.instance.afficher_message_combat(poke.nom + " " + _get_camp(poke) + " n'est plus gelé !")
		elif poke.statut == CapaciteData.StatutMajeur.BRULURE:
			poke.pv_actuels = max(poke.pv_actuels - int(poke.stats_max["pv"] / 16), 0)
		elif poke.statut == CapaciteData.StatutMajeur.POISON:
			poke.pv_actuels = max(poke.pv_actuels - int(poke.stats_max["pv"] / 8), 0)
		elif poke.statut == CapaciteData.StatutMajeur.POISON_GRAVE:
			poke.pv_actuels = max(poke.pv_actuels - int(poke.stats_max["pv"] / 16) * poke.nb_tours_statut, 0)
			poke.nb_tours_statut += 1
		if poke in camp_joueur:
			await SceneCombat.instance.mettre_a_jour_pv_joueur()
		else:
			await SceneCombat.instance.mettre_a_jour_pv_adverses()

func gerer_terrains():
	if not SceneCombat.instance: return
	var poke_joueur: PokemonInstance = SceneCombat.instance.poke_joueur
	var poke_adverse: PokemonInstance = SceneCombat.instance.poke_adverse
	if not poke_adverse or not poke_joueur: return
	var pokes: Array[PokemonInstance] = [poke_joueur, poke_adverse]
	if terrain_actuel == "CHAMP_HERBU":
		nb_tours_terrain += 1
		for p in pokes:
			if p.est_ko: continue
			if p.has_method("est_au_sol") and p.est_au_sol():
				if p.pv_actuels < p.stats_max["pv"]:
					var soin = floor(p.stats_max["pv"] / 16.0)
					if soin < 1: soin = 1
					p.pv_actuels = clampi(p.pv_actuels + int(soin), 0, p.stats_max["pv"])
					print("🌿 Le champ herbu soigne ", p.nom, " de ", soin, " PV.")
					await SceneCombat.instance.afficher_message_combat("🌿 Le champ herbu soigne " + p.nom + " " + _get_camp(p) + " de " + str(int(soin)) + "PV.")
					if p in camp_joueur:
						await SceneCombat.instance.mettre_a_jour_pv_joueur()
					else:
						await SceneCombat.instance.mettre_a_jour_pv_adverses()
		if nb_tours_terrain >= 5:
			terrain_actuel = "NORMAL"
			nb_tours_terrain = 0
			await SceneCombat.instance.afficher_message_combat("Le champ herbu disparait...")

# ======================================================
# --- FONCTIONS D'ACTIONS RÉELLES ---
# ======================================================
func _tenter_fuite(lanceur: PokemonInstance):
	print("🏃 ", lanceur.nom, " tente de fuir...")
	nb_tentatives_fuite += 1
	var v_ennemi = camp_ennemi[0].stats_max["vit"]
	var f = floor((lanceur.stats_max["vit"] * 128) / v_ennemi) + (30 * nb_tentatives_fuite)
	if( randi() % 256) < f:
		print("✅ Fuite réussie !")
		await _finir_combat("FUITE")
	else:
		print("❌ Échec de la fuite !")

func _utiliser_objet_en_combat(cible: PokemonInstance, item: ItemData):
	if item:
		print("🎒 Objet utilisé : ", item.nom)
		var succes = await item.utiliser(cible)
		if not succes:
			print("... mais cela n'a aucun effet ! ")

func _gerer_switch(sortant: PokemonInstance, entrant: PokemonInstance):
	print("🔃 ", sortant.nom, " revient ! Go ", entrant.nom, " !")
	if SceneCombat.instance:
		await SceneCombat.instance.afficher_message_combat(sortant.nom + " " + _get_camp(sortant) + " rentre sur le terrain. " + entrant.nom + ", Go !")
		if _get_camp(entrant) == "allié":
			SceneCombat.instance.poke_joueur = entrant
			SceneCombat.instance.mettre_a_jour_infos_joueur()
		else:
			SceneCombat.instance.poke_adverse = entrant
			SceneCombat.instance.mettre_a_jour_infos_adversaire()
	sortant.est_sur_le_terrain = false
	sortant.reset_combat()
	entrant.est_sur_le_terrain = true

func _finir_combat(resultat: String):
	print("🏁 FIN DU COMBAT : ", resultat)
	if SceneCombat.instance:
		await SceneCombat.instance.afficher_message_combat("🏁 FIN DU COMBAT : " + resultat)
	TransitionManager.changer_scene(Global.dernier_lieu_visite, "POSITION_JOUEUR", TransitionManager.Modes.IRIS)
	etat_actuel = BattleState.END
	nb_tentatives_fuite = 0

# ======================================================
# --- LE COEUR DE L'ACTION (Utilise nos briques) ---
# ======================================================
func _executer_attaque_complete(lanceur: PokemonInstance, cible_choisie: PokemonInstance, capacite_fixe: CapaciteData):
	var capa = capacite_fixe.duplicate()
	for action in capa.actions_speciales:
		if action.moment == ActionCapacite.MomentExecution.SUR_PROPRIETES:
			capa.type = action.modifier_type(meteo_actuelle) if action.has_method("modifier_type") else capa.type
			capa.precision = action.modifier_precision(lanceur, cible_choisie, meteo_actuelle, capa.precision) if action.has_method("modifier_precision") else capa.precision
			capa.priorite = action.modifier_priorite(terrain_actuel, meteo_actuelle, lanceur, cible_choisie, capa.priorite) if action.has_method("modifier_priorite") else capa.priorite
	var liste_des_cibles: Array[PokemonInstance] = _determiner_cibles_reelles(lanceur, cible_choisie, capa)
	if liste_des_cibles.is_empty() and capacite_fixe.cible != CapaciteData.Cible.TERRAIN_GLOBAL:
		print("💨 L'attaque échoue, il n'y a plus de cible !")
		return
	print("📢 ", lanceur.nom, " utilise ", capa.nom, " sur ", cible_choisie.nom, " !")
	await executer_message(lanceur, cible_choisie, capa)
	for action in capa.actions_speciales:
		if action.moment == ActionCapacite.MomentExecution.AVANT_ATTAQUE:
			var res = await action.executer_effet_special(lanceur, cible_choisie, meteo_actuelle)
			if res == "ECHEC" or res == "CHARGER": return
	if capa.puissance > 0:
		for cible in liste_des_cibles:
			if cible.est_ko: continue
			var attaque_touche = _calculer_si_attaque_touche(lanceur, cible, capa)
			if not attaque_touche:
				print("💨 Cela echoue contre ", cible.nom)
				await SceneCombat.instance.afficher_message_combat(cible.nom + _get_camp(cible) + " esquive l'attaque.")
				continue
			if cible.est_sous_abri:
				print(cible.nom, "se protège !")
				await SceneCombat.instance.afficher_message_combat("🛡️ " + lanceur.nom + " se protège !")
				continue
			if lanceur.est_apeure:
				print("😱 ", lanceur.nom, " est apeuré et ne peut pas attaquer !")
				await SceneCombat.instance.afficher_message_combat("😱 " + lanceur.nom + " est apeuré et ne peut pas attaquer !")
				continue
			if lanceur.statuts_volatils.has("attraction"):
				if randf() < 0.5:
					print("💖 ", lanceur.nom, " est cloué sur place par amour !")
					await SceneCombat.instance.afficher_message_combat("💖 " + lanceur.nom + " est cloué sur place par amour !")
					continue
				else:
					print(lanceur.nom, " n'est plus amoureux !")
					await SceneCombat.instance.afficher_message_combat(lanceur.nom + " n'est plus amoureux !")
					lanceur.statuts_volatils.erase("attraction")
			if lanceur.statuts_volatils.has("confusion"):
				lanceur.statuts_volatils["confusion"] -= 1
				if lanceur.statuts_volatils["confusion"] <= 0:
					print(lanceur.nom, " n'est plus confus !")
					await SceneCombat.instance.afficher_message_combat(lanceur.nom + " n'est plus confus !")
					lanceur.statuts_volatils.erase("confusion")
				else:
					print("🌀 ", lanceur.nom, " est confus !")
					if randf() < 0.5:
						print(lanceur.nom, " se blesse dans sa confusion !")
						await SceneCombat.instance.afficher_message_combat(lanceur.nom + " se blesse dans sa confusion !")
						var puissance_confusion = 40
						var degats_confusion = int((((((2 * lanceur.niveau) + 2 * puissance_confusion * lanceur.stats_max["atq"]) / lanceur.stats_max["def"]) / 50) + 2))
						lanceur.pv_actuels -= degats_confusion
						continue
			if lanceur.statut == CapaciteData.StatutMajeur.SOMMEIL:
				print("💤 ", lanceur.nom, " dort profondément.")
				await SceneCombat.instance.afficher_message_combat("💤 " + lanceur.nom + " dort profondément.")
				continue
			if lanceur.statut == CapaciteData.StatutMajeur.PARALYSIE:
				if randi() % 4 == 0:
					print("⚡ ", lanceur.nom, " est paralysé et ne peut pas bouger !")
					await SceneCombat.instance.afficher_message_combat("⚡ " + lanceur.nom + " est paralysé et ne peut pas bouger !")
					continue
			var nombre_de_coups = 1
			for action in capa.actions_speciales:
				if action.has_method("calculer_nombre_de_coups"):
					nombre_de_coups = action.calculer_nombre_de_coups()
					break
			var multiplicateur_de_zone = 0.75 if liste_des_cibles.size() > 1 else 1.0
			var nombre_de_coups_effectues = 0
			for i in range(nombre_de_coups):
				if cible.est_ko: break
				await _calculer_et_appliquer_degats(lanceur, cible, capa, multiplicateur_de_zone)
				nombre_de_coups_effectues += 1
			if nombre_de_coups_effectues > 1 and SceneCombat.instance:
				await SceneCombat.instance.afficher_message_combat("Touché " + str(nombre_de_coups_effectues) + " fois !")
	for action in capa.actions_speciales:
		if action.moment == ActionCapacite.MomentExecution.APRES_ATTAQUE:
			for cible in liste_des_cibles:
				await action.executer_effet_special(lanceur, cible, meteo_actuelle)
			if capa.cible == CapaciteData.Cible.TERRAIN_GLOBAL:
				await action.executer_effet_special(lanceur, lanceur, meteo_actuelle)
	if lanceur.objet_tenu:
		for action in lanceur.objet_tenu.effets:
			if action.declencheur == ActionItem.Trigger.SUR_PP_EPUISE:
				var est_consomme = action.appliquer_effet(lanceur)
				if est_consomme: lanceur.objet_tenu = null
	_verifier_objets_fin_action(lanceur)

func executer_message(lanceur: PokemonInstance, cible: PokemonInstance, capacite: CapaciteData):
	var modele_texte = capacite.message_utilisation if not capacite.message_utilisation.is_empty() else "{lanceur} utilise {capacite} !"
	var contexte = {
		"lanceur": lanceur.nom,
		"cible": cible.nom,
		"capacite": capacite.nom,
		"camp_lanceur": _get_camp(lanceur),
		"camp_cible": _get_camp(cible)
	}
	var messsage_final = modele_texte.format(contexte)
	if SceneCombat.instance:
		await SceneCombat.instance.afficher_message_combat(messsage_final)

func _get_camp(poke: PokemonInstance) -> String:
	var poke_dans_camp_joueur: bool = poke in camp_joueur
	var camp_final: String = "adverse"
	if poke_dans_camp_joueur == true:
		camp_final = "allié"
	return camp_final

func _calculer_si_attaque_touche(lanceur: PokemonInstance, cible: PokemonInstance, capa: CapaciteData) -> bool:
	if capa.precision == 0: return true
	var cran_prec = lanceur.etages_stats["precision"]
	var cran_esqu = cible.etages_stats["esquive"]
	var etage_final = clampi(cran_prec - cran_esqu, -6, 6)
	var ratios = [3.0/9.0, 3.0/8.0, 3.0/7.0, 3.0/6.0, 3.0/5.0, 3.0/4.0, 1.0, 4.0/3.0, 5.0/3.0, 6.0/3.0, 7.0/3.0, 8.0/3.0, 9.0/3.0]
	var multiplicateur = ratios[etage_final + 6]
	var chance = capa.precision * multiplicateur
	return (randi() % 100) < chance

# ======================================================
# --- LOGIQUE DE CIBLAGE (Le cerveau du Multi) ---
# ======================================================
func _determiner_cibles_reelles(lanceur: PokemonInstance, cible_choisie: PokemonInstance, capa: CapaciteData) -> Array[PokemonInstance]:
	var cibles: Array[PokemonInstance] = []
	var mon_camp = camp_joueur if camp_joueur.has(lanceur) else camp_ennemi
	var camp_adverse = camp_ennemi if mon_camp == camp_joueur else camp_joueur
	match capa.cible:
		CapaciteData.Cible.CIBLE_UNIQUE:
			if not cible_choisie.est_ko: cibles.append(cible_choisie)
		CapaciteData.Cible.CIBLE_UNIQUE_ADJACENTE:
			if _est_adjacent(lanceur, cible_choisie) and not cible_choisie.est_ko:
				cibles.append(cible_choisie)
		CapaciteData.Cible.ENNEMI_ADJACENT_ALEATOIRE:
			var potentiels = camp_adverse.filter(func(p: PokemonInstance): return _est_adjacent(lanceur, p) and not p.est_ko)
			if not potentiels.is_empty(): cibles.append(potentiels.pick_random())
		CapaciteData.Cible.TOUS_ENNEMI:
			for p in camp_adverse: if not p.est_ko: cibles.append(p)
		CapaciteData.Cible.TOUS_ENNEMIS_ADJACENTS:
			for p in camp_adverse:
				if _est_adjacent(lanceur, p) and not p.est_ko: cibles.append(p)
		CapaciteData.Cible.SOI_MEME:
			cibles.append(lanceur)
		CapaciteData.Cible.ALLIE:
			if cible_choisie != lanceur and mon_camp.has(cible_choisie):
				cibles.append(cible_choisie)
		CapaciteData.Cible.TOUS_ALLIES:
			for p in mon_camp:
				if not p.est_ko: cibles.append(p)
		CapaciteData.Cible.TOUS_ADJACENTS:
			var tout_le_monde = mon_camp + camp_ennemi
			for p in tout_le_monde:
				if _est_adjacent(lanceur, p) and not p.est_ko: cibles.append(p)
		CapaciteData.Cible.TOUT_LE_TERRAIN:
			for p in camp_joueur + camp_ennemi:
				if p != lanceur and not p.est_ko: cibles.append(p)
		CapaciteData.Cible.TERRAIN_GLOBAL:
			cibles.clear()
	return cibles

func _est_adjacent(lanceur: PokemonInstance, cible: PokemonInstance) -> bool:
	if lanceur == cible: return false
	var pos_l = lanceur.emplacement_index
	var pos_c = cible.emplacement_index
	return abs(pos_l - pos_c) <= 1

# ======================================================
# --- FORMULE DE DÉGÂTS OFFICIELLE (GEN 4) ---
# ======================================================*
func _calculer_et_appliquer_degats(lanceur: PokemonInstance, cible: PokemonInstance, capacite: CapaciteData, mult_zone: float = 1.0):
	var p = float(capacite.puissance)
	for action in capacite.actions_speciales:
		if action.moment == ActionCapacite.MomentExecution.SUR_CALCUL_PUISSANCE or action.moment == ActionCapacite.MomentExecution.SUR_PROPRIETES:
			var boost = action.calculer_boost_puissance(lanceur, cible, meteo_actuelle) if action.has_method("calculer_boost_puissance") else 1.0
			print("boost : ", boost)
			p *= boost
	print("cible_avant : ", cible.stats_max)
	print("lanceur_avant : ", lanceur.stats_max)
	lanceur.calculer_stats()
	cible.calculer_stats()
	print("cible_après : ", cible.stats_max)
	print("lanceur_après : ", lanceur.stats_max)
	var a = float(lanceur.stats_max["atq_spe"] if capacite.categorie == CapaciteData.Categorie.SPECIALE else lanceur.stats_max["atq"])
	var d = float(cible.stats_max["def_spe"]) if capacite.categorie == CapaciteData.Categorie.SPECIALE else cible.stats_max["def"]
	for action in capacite.actions_speciales:
		if action.has_method("get_stat_defense_alternative"):
			var alt = action.get_stat_defense_alternative()
			d = float(cible.stats_max["def_spe"]) if alt == ModifStat.Stat.DEFENSE_SPE else cible.stats_max["def"]
	var degats = floor(floor(floor(2 * lanceur.niveau / 5.0 + 2) * p * a / d) / 50.0) + 2
	var stab = 1.5 if lanceur.espece.types.has(capacite.type) else 1.0
	var rnd = randf_range(0.85, 1.0)
	var efficacite = _verifier_si_super_efficace(capacite.type, cible.espece.types)
	print("efficacite : ", efficacite)
	var total = floor(degats * stab * rnd * mult_zone * efficacite)
	var est_super_efficace = efficacite > 1
	if terrain_actuel == "CHAMP_HERBU":
		if capacite.type == CapaciteData.MoveType.PLANTE and lanceur.est_au_sol():
			total *= 1.3
			await SceneCombat.instance.afficher_message_combat("Le champ herbu amplifie " + capacite.nom + ".")
		if capacite.nom == "Séisme" or capacite.nom == "Piétisol" or capacite.nom == "Ampleur":
			total *= 0.5
			await SceneCombat.instance.afficher_message_combat("Le champ herbu atténue " + capacite.nom + ".")
	if cible.objet_tenu:
		var contexte_degats = {
			"moment": "SUR_CALCUL_DEGATS",
			"type_attaque": capacite.type,
			"categorie": capacite.categorie,
			"lanceur": lanceur,
			"est_super_efficace": est_super_efficace,
			"degats": total
		}
		for action in  cible.objet_tenu.effets:
			if action.declencheur == ActionItem.Trigger.SUR_CALCUL_DEGATS:
				if action.appliquer_effet(cible, contexte_degats):
					if "degats" in contexte_degats:
						total = contexte_degats["degats"]
					if cible.objet_tenu.est_consommable:
						cible.objet_tenu = null
					break
	var survie_garantie = false
	for action in capacite.actions_speciales: if action is ActionFauxChage: survie_garantie = true
	var degats_infliges: int = cible.pv_actuels
	if survie_garantie: cible.pv_actuels = max(1, cible.pv_actuels - int(total))
	else: cible.pv_actuels = max(0, cible.pv_actuels - int(total))
	degats_infliges -= cible.pv_actuels
	print("degats : ", degats_infliges)
	var message_efficacite: String = ""
	if efficacite == 0:
		message_efficacite = "Ca n'affecte pas le " + cible.nom + " " + _get_camp(cible) + " !"
	if efficacite == 0.25:
		message_efficacite = "Ce n'est variment pas très efficace sur le " + cible.nom + " " + _get_camp(cible) + " !"
	if efficacite == 0.5:
		message_efficacite = "Ce n'est pas très efficace sur le " + cible.nom + " " + _get_camp(cible) + " !"
	if efficacite == 2:
		message_efficacite = "C'est très efficace sur le " + cible.nom + " " + _get_camp(cible) + " !"
	if efficacite == 4:
		message_efficacite = "C'est variment très efficace sur le " + cible.nom + " " + _get_camp(cible) + " !"
	if SceneCombat.instance:
		if cible in camp_joueur:
			await SceneCombat.instance.mettre_a_jour_pv_joueur()
		else:
			await SceneCombat.instance.mettre_a_jour_pv_adverses()
		if efficacite != 1:
			await SceneCombat.instance.afficher_message_combat(message_efficacite)
	_verifier_objets_sur_pv(cible)
	if capacite.ratio_drain > 0:
		var d_drain = clampi(lanceur.pv_actuels + floor(degats_infliges * capacite.ratio_drain), 0, lanceur.stats_max["pv"]) - lanceur.pv_actuels
		lanceur.pv_actuels = clampi(lanceur.pv_actuels + floor(degats_infliges * capacite.ratio_drain), 0, lanceur.stats_max["pv"])
		print("💥 Drain : +", d_drain, " PV")
		await SceneCombat.instance.afficher_message_combat(lanceur.nom + " " + _get_camp(lanceur) + " draine l'energie de " + cible.nom + " " + _get_camp(cible) + ".")
		await SceneCombat.instance.afficher_message_combat(lanceur.nom + " " + _get_camp(lanceur) + " récupère " + str(d_drain) + "PV.")
		await SceneCombat.instance.mettre_a_jour_pv_joueur()
		await SceneCombat.instance.mettre_a_jour_pv_adverses()
	if capacite.ratio_recul > 0:
		if not (lanceur.talent_combat and lanceur.talent_combat.nom == "Tête de Roc"):
			var d_recul = clampi(floor(degats_infliges * capacite.ratio_recul), 1, lanceur.pv_actuels)
			lanceur.pv_actuels -= d_recul
			print("💥 Recul : -", d_recul, " PV")
			await SceneCombat.instance.afficher_message_combat(lanceur.nom + " " + _get_camp(lanceur) + " se blesse dans son attaque.")
			await SceneCombat.instance.afficher_message_combat(lanceur.nom + " " + _get_camp(lanceur) + " prend " + str(d_recul) + "PV de dégats.")
			await SceneCombat.instance.mettre_a_jour_pv_joueur()
			await SceneCombat.instance.mettre_a_jour_pv_adverses()

func _verifier_objets_sur_pv(pokemon: PokemonInstance):
	if pokemon.est_ko: return
	if pokemon.objet_tenu:
		var contexte_pv = { "moment": "SUR_PV_CHANGES" }
		for action in pokemon.objet_tenu.effets:
			if action.declencheur == ActionItem.Trigger.SUR_PV_CHANGES:
				if action.appliquer_effet(pokemon, contexte_pv):
					if pokemon.objet_tenu.est_consommable:
						pokemon.objet_tenu = null
					break

func _verifier_objets_fin_action(pokemon: PokemonInstance):
	if pokemon.est_ko: return
	if pokemon.objet_tenu:
		for action in pokemon.objet_tenu.effets:
			if action.declencheur == ActionItem.Trigger.FIN_DE_TOUR or action.declencheur == ActionItem.Trigger.SUR_PP_EPUISE:
				if action.appliquer_effet(pokemon):
					if pokemon.objet_tenu.est_consommable:
						pokemon.objet_tenu = null
					break

func _verifier_si_super_efficace(type_cap, types_cible) -> float:
	var multiplicateur_total = 1.0
	if TABLE_TYPES.has(type_cap):
		var resistances_attaquant = TABLE_TYPES[type_cap]
		for type_c in types_cible:
			if resistances_attaquant.has(type_c):
				multiplicateur_total *= resistances_attaquant[type_c]
	return multiplicateur_total

func appliquer_statut(cible: PokemonInstance, nouveau_statut: CapaciteData.StatutMajeur, nb_tours: int = 0):
	cible.statut = nouveau_statut
	cible.nb_tours_statut = nb_tours
	if cible.objet_tenu:
		for action in cible.objet_tenu.effets:
			if action.declencheur == ActionItem.Trigger.SUR_STATUT_RECU:
				var est_consomme = action.appliquer_effet(cible)
				if est_consomme: cible.objet_tenu = null

func appliquer_statut_volatil(cible: PokemonInstance, nom_effet: String, valeur: Variant):
	cible.statuts_volatils[nom_effet] = valeur
	if cible.objet_tenu:
		for effet in cible.objet_tenu.effets:
			if effet.declencheur == ActionItem.Trigger.SUR_STATUT_RECU:
				var consomme = effet.appliquer_effet(cible)
				if consomme: cible.objet_tenu = null

# ======================================================
# --- UTILITAIRES DE COMBAT ---
# ======================================================
func _calculer_prio_attaque(action: BattleAction) -> int:
	var p = action.ressource.priorite
	for a_speciale in action.ressource.actions_speciales:
		if a_speciale.has_method("modifier_priorite"):
			p = a_speciale.modifier_priorite(terrain_actuel, meteo_actuelle, action.lanceur, action.cible_principale, p)
	return p

func _verifier_morts_sur_le_terrain():
	for p in camp_joueur + camp_ennemi:
		if p.pv_actuels <= 0:
			print("💀 ", p.nom, " est K.O. !")
			p.est_ko = true
		else:
			p.est_ko = false
	if SceneCombat.instance.poke_joueur.est_ko == true:
		if camp_joueur.all(func(p: PokemonInstance): return p.est_ko):
			_finir_combat("DEFAITE")
		else:
			InterfaceEquipeCombat.instance.state = InterfaceEquipeCombat.instance.State.BATTLE_KO
			InterfaceEquipeCombat.instance.ouvrir()
			await InterfaceEquipeCombat.instance.poke_choisi
			print("Global.id_poke_choisi : ", Global.id_poke_choisi)
			SceneCombat.instance.poke_joueur = SceneCombat.instance.equipe_joueur[Global.id_poke_choisi]
			return
	elif camp_ennemi.all(func(p: PokemonInstance): return p.est_ko): _finir_combat("VICTOIRE")
	return

func _trier_les_actions(a: BattleAction, b: BattleAction) -> bool:
	var poids = {"FUITE": 100, "OBJET": 90, "SWITCH": 80, "ATTAQUE": 0}
	var a_custap = a.type_action == "ATTAQUE" and a.lanceur.statuts_volatils.get("priorite", false)
	var b_custap = b.type_action == "ATTAQUE" and b.lanceur.statuts_volatils.get("priorite", false)
	a.lanceur.calculer_stats()
	b.lanceur.calculer_stats()
	if a_custap and not b_custap:
		a.lanceur.statuts_volatils.erase("priorite")
		if a.lanceur.objet_tenu and a.lanceur.objet_tenu.est_consommable: a.lanceur.objet_tenu = null
		return true
	if b_custap and not a_custap:
		b.lanceur.statuts_volatils.erase("priorite")
		if b.lanceur.objet_tenu and b.lanceur.objet_tenu.est_consommable: b.lanceur.objet_tenu = null
		return false
	if a_custap and b_custap:
		a.lanceur.statuts_volatils.erase("priorite")
		b.lanceur.statuts_volatils.erase("priorite")
		if a.lanceur.objet_tenu and a.lanceur.objet_tenu.est_consommable: a.lanceur.objet_tenu = null
		if b.lanceur.objet_tenu and b.lanceur.objet_tenu.est_consommable: b.lanceur.objet_tenu = null
		return a.lanceur.stats_max["vit"] > b.lanceur.stats_max["vit"]
	if poids[a.type_action] != poids[b.type_action]:
		return poids[a.type_action] > poids[b.type_action]
	if a.type_action == "ATTAQUE" and b.type_action == "ATTAQUE":
		if a.priorite_finale != b.priorite_finale:
			return a.priorite_finale > b.priorite_finale
	return a.lanceur.stats_max["vit"] > b.lanceur.stats_max["vit"]

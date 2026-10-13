extends Node
class_name PokemonManager

var toutes_les_natures: Array[NatureData] = []

func _ready():
	_charger_natures_depuis_dossier()

func _charger_natures_depuis_dossier():
	toutes_les_natures.clear()
	var chemin = "res://Ressources/Pokemons/Natures/"
	var dossier = DirAccess.open(chemin)
	if dossier:
		dossier.list_dir_begin()
		var nom_fichier = dossier.get_next()
		while nom_fichier != "":
			if not dossier.current_is_dir() and nom_fichier.ends_with(".tres"):
				var nature_res = load(chemin + nom_fichier)
				if nature_res is NatureData:
					toutes_les_natures.append(nature_res)
			nom_fichier = dossier.get_next()
		dossier.list_dir_end()
		print("🌿 PokemonManager : ", toutes_les_natures.size(), " natures prêtes !")
	else:
		print("⚠️ ERREUR : Impossible d'ouvrir le dossier des natures à l'emplacement : ", chemin)

# ======================================================
# --- GÉNÉRATEUR DE POKÉMON ---
# ======================================================
func generer_pokemon(espece_res: PokemonEspece, niv: int) -> PokemonInstance:
	var poke = PokemonInstance.new()
	poke.generer_nouveau(espece_res, niv)
	_charger_natures_depuis_dossier()
	if toutes_les_natures.size() > 0:
		poke.nature = toutes_les_natures.pick_random()
	else:
		print("⚠️ ERREUR : Aucune nature trouvée dans le dossier !")
	if not espece_res.talent_possibles.is_empty():
		poke.talent_naturel = espece_res.talent_possibles.pick_random()
		poke.talent_combat = poke.talent_naturel
	poke.capacites = _generer_moves_initiaux(espece_res, niv)
	poke.calculer_stats()
	poke.pv_actuels = poke.stats_max["pv"]
	return poke

func _generer_moves_initiaux(esp: PokemonEspece, niv: int) -> Array[Dictionary]:
	var pool: Array[CapaciteData] = []
	# On prend les attaques de départ (niveau 1)
	pool.append_array(esp.attques_de_depart)
	# On ajoute les attaques apprises par montée de niveau
	for apprentissage in esp.attaques_par_niveau:
		if apprentissage.niveau <= niv:
			if not pool.has(apprentissage.capacite):
				pool.append(apprentissage.capacite)
	# On garde les 4 plus récentes
	if pool.size() > 4:
		pool = pool.slice(pool.size() - 4, pool.size())
	var res: Array[Dictionary] = []
	for c in pool:
		res.append({
			"data": c,
			"pp": c.pp_base,
			"pp_max": c.pp_base,
			"pp_boost": 0
		})
	return res

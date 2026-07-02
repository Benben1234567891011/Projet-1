extends ActionCapacite
class_name ActionProtection

@export var nom_effet: String = "mur_lumiere"
@export var duree_base: int = 5
@export var duree_avec_objet: int = 8
@export var nom_objet_boost: String = "Lumargile"

func executer_effet_special(lanceur: PokemonInstance, _cible: PokemonInstance, _meteo: String) -> String:
	if lanceur.effets_de_camp[nom_effet] > 0:
		print("❌ ", nom_effet, " est déjà actif !")
		return "ECHEC"
	var duree = duree_base
	if lanceur.objet_tenu and lanceur.objet_tenu.nom == nom_objet_boost:
		duree = duree_avec_objet
		print("💎 Lumargile prolonge l'effet !")
	lanceur.effets_de_camp[nom_effet] = duree
	print("✨ Un mur de lumière protège votre équipe pendant ", duree, " tours !")
	return "OK"

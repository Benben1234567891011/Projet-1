extends ActionCapacite
class_name ActionChargeMeteo

@export_group("Condition de Charge")
@export var meteo_qui_annule_charge: String = "SOLEIL"
@export var message_charge: String = "absorbe les rayonnements du soleil !"

@export_group("Malus Météo")
@export var division_si_mauvaise_meteo: bool = true
@export var meteo_malus: Array[String] = ["PLUIE", "GRELE", "TEMPETE_SABLE"]

func _init():
	moment = MomentExecution.AVANT_ATTAQUE

func calculer_boost_puissance(lanceur: PokemonInstance, _cible: PokemonInstance, meteo_actuelle: String) -> float:
	if division_si_mauvaise_meteo and meteo_malus.has(meteo_actuelle):
		print("💧 La météo affaiblit l'attaque !")
		return 0.5
	return 1.0

func executer_effet_special(lanceur: PokemonInstance, _cible: PokemonInstance, meteo_actuelle: String) -> String:
	var a_herbe_pouvoir = (lanceur.objet_tenu and lanceur.objet_tenu.nom == "Herbe Pouvoir")
	if lanceur.statut_combat_charge == true:
		lanceur.statut_combat_charge = false
		return "OK"
	if a_herbe_pouvoir:
		print("🌿 L'Herbe Pouvoir se consume !")
		lanceur.objet_tenu = null
		return "OK"
	if meteo_actuelle == meteo_qui_annule_charge:
		print("☀️ La météo est bonne ! Pas besoin de charger.")
		return "OK"
	lanceur.statut_combat_charge = true
	print(lanceur.nom, " ", message_charge)
	return "CHARGER"

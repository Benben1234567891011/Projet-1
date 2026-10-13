extends ActionCapacite
class_name ActionChangerTalent

@export var nouveau_talent: TalentData
@export var talents_bloques: Array[String] = [
	"Absentéisme",
	"Banc",
	"Bouclier-Carcan",
	"Commandant",
	"Déclic Tactique",
	"Dégobage",
	"Fantômasque",
	"Hypersommeil",
	"Multi-Type",
	"Rassemblement",
	"Synergie",
	"Système Alpha",
	"Tête de Gel"
]

func executer_effet_special(_lanceur: PokemonInstance, cible: PokemonInstance, _meteo: String) -> String:
	if not cible.has_method("get"): return "ECHEC"
	if not cible.talent_combat:
		if cible.talent_naturel:
			cible.talent_combat = cible.talent_naturel
		else:
			print("not talent combat and not talent naturel")
			return "ECHEC"
	if talents_bloques.has(cible.talent_combat.nom):
		print("❌ Impossible de changer le talent de ", cible.nom)
		return "ECHEC"
	if cible.talent_combat.nom == nouveau_talent.nom:
		print("❌ ", cible.nom, " a déjà le talent ", nouveau_talent.nom)
		return "ECHEC"
	cible.talent_combat = nouveau_talent
	print("🌀 Le talent de ", cible.nom, " devient : ", nouveau_talent.nom)
	await SceneCombat.instance.afficher_message_combat("🌀 Le talent de " + cible.nom + " devient : " + nouveau_talent.nom)
	if cible.has_method("declencher_talent"):
		cible.declencher_talent(TalentData.Trigger.SUR_ENTREE, _lanceur)
	return "OK"

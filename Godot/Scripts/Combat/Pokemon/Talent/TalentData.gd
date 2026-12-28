extends Resource
class_name TalentData

@export_group("Identité")
@export var nom: String = ""
@export_multiline var description: String = ""

@export_group("Déclencheur")
enum Trigger {
	SUR_ENTREE, # Ex: Intimidation
	SUR_ATTAQUE_RECUE, # Ex: Intimidation
	SUR_ATTAQUE_DONNEE, # Ex: Technicien
	FIN_DE_TOUR, # Ex: Turbo / Récolte
	PERMANENT, # Ex: Lévitation
	SUR_CALCUL_PUISSANCE, # Pour Engrais, Brasier, Torrent, Technicien...
	SUR_CALCUL_STAT, # Pour Chlorophylle, Coloforce, Peau Dure...
	VERIFIER_IMMUNITE_STATUT, # Pour Insonomie, Vaccin, Agitation...
	VERIFIER_RECUL # Pour Tête de Roc, Garde Magik...
}
@export var declencheur: Trigger = Trigger.SUR_ENTREE

@export_group("Effets")
@export var effets: Array[ActionCombatData] = []

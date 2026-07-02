extends ActionCombatData
class_name ActionEmpecheStatut

@export var statuts_a_empecher: Array[CapaciteData.StatutMajeur] = [CapaciteData.StatutMajeur.SOMMEIL]

func executer_effet(porteur: Resource, adversaire: Resource):
	for s in statuts_a_empecher:
		if porteur.statut == s:
			porteur.statut = CapaciteData.StatutMajeur.AUCUN
			porteur.nb_tours_statut = 0

extends ActionPNJData
class_name ActionEnvoyerCourrier

@export var messages_a_envoyer: Array[Message] = []

func executer(pnj: CharacterBody2D):
	for msg in messages_a_envoyer:
		var deja_envoye = Global.messages.any(func(m): return m.id == msg.id)
		if not deja_envoye:
			var msg_copie = msg.duplicate()
			msg_copie.expediteur = msg_copie.expediteur.replace("{rival_nom}", Global.personnage_actif.rival_nom)
			msg_copie.contenu = msg_copie.contenu.replace("{nom}", Global.personnage_actif.nom).replace("{rival_nom}", Global.personnage_actif.rival_nom)
			msg_copie.destinataire = Global.personnage_actif.nom
			Global.ajouter_message(msg_copie)

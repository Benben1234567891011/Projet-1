extends Node
class_name DonneesMap

@export_group("Identité")
@export var nom_lieu: String = ""
@export_enum("BATIMENTS_CHEMINS_DES_VILLES", "GROTTES", "GROTTES_ENNEIGEES_GLACEES", "HAUTES_HERBES_FLEURS_ROUTE", "NEIGE", "OCEAN_GROTTES_DE_LA_PLAGE", "PARC_VOLCANIQUE", "STEPPES", "ULTRA-DIMENSION", "HAUTE_ATMOSPHERE") var type_environnement: String = "BATIMENTS_CHEMINS_DES_VILLES"
@export_group("Audio")
@export var musique_bgm: AudioStream

func _ready():
	Global.charger_donnees_map(self)

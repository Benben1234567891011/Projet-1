extends Node
class_name Objet

enum TypeObjet {OBJETS, SOINS, OBJETS_DE_COMBAT, OBJETS_RARES, BALLS, CT_ET_CS, BAIES, LETTRES}

@export var id: String = "" # Ex: "potion"
@export var nom: String = "" # Ex: "Potion"
@export_multiline var description: String = ""
@export var type: TypeObjet = TypeObjet.SOINS
@export var icone: Texture2D
@export var prix_achat: int = 0
@export var utilisable_en_combat: bool = true
@export var utilisable_en_combat_dresseur: bool = true

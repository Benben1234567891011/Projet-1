extends Resource
class_name ItemData

# ======================================================
# --- IDENTITÉ ---
# ======================================================
@export_group("Identité")
@export var nom: String = ""
@export_multiline var description: String = ""
@export var icone: Texture2D

# ======================================================
# --- POCHE & ÉCONOMIE ---
# ======================================================
@export_group("Sac & Economie")
@export_enum("Objets", "Médicaments", "Objets de Combat", "Objets Rares", "Balls", "CT & CS", "Baies", "Lettres") var poche: String = "Objets"
@export var prix_achat: int = 100
@export var prix_revente: int = 50 # Mettre -1 si l'objet ne peut pas être vendu

# ======================================================
# --- PROPRIÉTÉS LOGIQUES ---
# ======================================================
@export_group("Logique d'utilisation")
@export var est_consommable: bool = true
@export var peut_etre_tenu: bool = true
@export var utilisable_en_combat: bool = true
@export var utilisable_sur_cible_combat: bool = false
@export var utilisable_hors_combat: bool = true
@export var utilisable_sur_cible_dehors: bool = false

# ======================================================
# --- EFFETS ---
# ======================================================
@export_group("Effets & Specificités")
@export var effets: Array[ActionItem]= []
@export var capacite_enseignee: CapaciteData

func utiliser(cible: PokemonInstance = null) -> bool:
	if effets.is_empty(): return false
	var succes_global = false
	for effet in effets:
		succes_global = await effet.appliquer_effet(cible)
	print("succes_global : ", succes_global)
	if succes_global == true:
		Global.retirer_objet(self, 1)
	return succes_global

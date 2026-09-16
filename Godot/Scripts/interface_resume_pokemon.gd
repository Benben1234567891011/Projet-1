extends CanvasLayer
class_name InterfaceResumePokemon
static var instance: InterfaceResumePokemon

@onready var panel_memo = $PanelMemo
@onready var label_nom_memo = $PanelMemo/LabelNomMemo
@onready var label_nom_poke_memo = $PanelMemo/LabelNomPokeMemo
@onready var label_numero_memo = $PanelMemo/LabelNumeroMemo
@onready var label_numero_poke_memo = $PanelMemo/LabelNumeroPokeMemo
@onready var label_niveau_memo = $PanelMemo/LabelNiveauMemo
@onready var label_niveau_poke_memo = $PanelMemo/LabelNiveauPokeMemo
@onready var label_type_memo = $PanelMemo/LabelTypeMemo
@onready var icone_type_poke_memo = $PanelMemo/IconeTypePokeMemo
@onready var icone_type_poke_memo_2 = $PanelMemo/IconeTypePokeMemo2
@onready var label_do_memo = $PanelMemo/LabelDOMemo
@onready var label_do_poke_memo = $PanelMemo/LabelDOPokeMemo
@onready var label_numero_id_memo = $PanelMemo/LabelNumeroIDMemo
@onready var label_numero_id_poke_memo = $PanelMemo/LabelNumeroIDPokeMemo
@onready var label_points_exp_memo = $PanelMemo/LabelPointsEXPMemo
@onready var label_points_exp_poke_memo = $PanelMemo/LabelPointsEXPPokeMemo
@onready var label_niveau_suivant_memo = $PanelMemo/LabelNiveauSuivantMemo
@onready var label_niveau_suivant_poke_memo = $PanelMemo/LabelNiveauSuivantPokeMemo
@onready var label_objet_memo = $PanelMemo/LabelObjetMemo
@onready var icone_objet_poke_memo = $PanelMemo/IconeObjetPokeMemo
@onready var label_date_memo = $PanelMemo/LabelDateMemo
@onready var label_provenance_memo = $PanelMemo/LabelProvenanceMemo
@onready var fond_barre_pv_memo = $PanelMemo/FondBarrePvMemo
@onready var barre_pv_memo = $PanelMemo/BarrePVMemo
@onready var label_exp_memo = $PanelMemo/LabelExpMemo
@onready var icone_poke = $IconePoke
@onready var label_nom_poke = $LabelNomPoke
@onready var icone_genre_poke = $IconeGenrePoke
@onready var bouton_fermer: Button = $BoutonFermer
@onready var panel_stats: Panel = $PanelStats
@onready var label_nature_stat: Label = $PanelStats/LabelNatureStat
@onready var label_pv_stat: Label = $PanelStats/LabelPVStat
@onready var label_attaque_stat: Label = $PanelStats/LabelAttaqueStat
@onready var label_defense_stat: Label = $PanelStats/LabelDefenseStat
@onready var label_attaque_spe_stat: Label = $PanelStats/LabelAttaqueSpeStat
@onready var label_defense_spe_stat: Label = $PanelStats/LabelDefenseSpeStat
@onready var label_vitesse_stat: Label = $PanelStats/LabelVitesseStat
@onready var label_pv_poke_stat: Label = $PanelStats/LabelPVPokeStat
@onready var label_attaque_poke_stat: Label = $PanelStats/LabelAttaquePokeStat
@onready var label_defense_poke_stat: Label = $PanelStats/LabelDefensePokeStat
@onready var label_attaque_spe_poke_stat: Label = $PanelStats/LabelAttaqueSpePokeStat
@onready var label_defense_spe_poke_stat: Label = $PanelStats/LabelDefenseSpePokeStat
@onready var label_vitesse_poke_stat: Label = $PanelStats/LabelVitessePokeStat
@onready var bouton_stat: Button = $BoutonStat
@onready var label_talent_stat: Label = $PanelStats/LabelTalentStat
@onready var label_talent_poke_stat: Label = $PanelStats/LabelTalentPokeStat
@onready var label_description_talent_stat: RichTextLabel = $PanelStats/LabelDescriptionTalentStat
@onready var bouton_memo: Button = $BoutonMemo
@onready var panel_attaques: Panel = $PanelAttaques
@onready var label_type_attaques: Label = $PanelAttaques/LabelTypeAttaques
@onready var label_categorie_attaques: Label = $PanelAttaques/LabelCategorieAttaques
@onready var label_puissance_attaques: Label = $PanelAttaques/LabelPuissanceAttaques
@onready var label_precision_attaques: Label = $PanelAttaques/LabelPrecisionAttaques
@onready var label_nom_attaque_1_attaques: Label = $PanelAttaques/LabelNomAttaque1Attaques
@onready var label_nom_attaque_2_attaques: Label = $PanelAttaques/LabelNomAttaque2Attaques
@onready var label_nom_attaque_3_attaques: Label = $PanelAttaques/LabelNomAttaque3Attaques
@onready var label_nom_attaque_4_attaques: Label = $PanelAttaques/LabelNomAttaque4Attaques
@onready var label_pp_1_attaques: Label = $PanelAttaques/LabelPP1Attaques
@onready var label_pp_2_attaques: Label = $PanelAttaques/LabelPP2Attaques
@onready var label_pp_3_attaques: Label = $PanelAttaques/LabelPP3Attaques
@onready var label_pp_4_attaques: Label = $PanelAttaques/LabelPP4Attaques
@onready var label_puissance_poke_attaques: Label = $PanelAttaques/LabelPuissancePokeAttaques
@onready var label_precision_poke_attaques: Label = $PanelAttaques/LabelPrecisionPokeAttaques
@onready var label_descripton_poke_attaques: RichTextLabel = $PanelAttaques/LabelDescriptonPokeAttaques
@onready var label_pp_1_poke_attaques: Label = $PanelAttaques/LabelPP1PokeAttaques
@onready var label_pp_2_poke_attaques: Label = $PanelAttaques/LabelPP2PokeAttaques
@onready var label_pp_3_poke_attaques: Label = $PanelAttaques/LabelPP3PokeAttaques
@onready var label_pp_4_poke_attaques: Label = $PanelAttaques/LabelPP4PokeAttaques
@onready var icone_type_attaques: TextureRect = $PanelAttaques/IconeTypeAttaques
@onready var icone_categorie_attaques: TextureRect = $PanelAttaques/IconeCategorieAttaques
@onready var icone_type_1_attaques: TextureRect = $PanelAttaques/IconeType1Attaques
@onready var icone_type_2_attaques: TextureRect = $PanelAttaques/IconeType2Attaques
@onready var icone_type_3_attaques: TextureRect = $PanelAttaques/IconeType3Attaques
@onready var icone_type_4_attaques: TextureRect = $PanelAttaques/IconeType4Attaques
@onready var bouton_attaques: Button = $BoutonAttaques
@onready var selecteur_1_attaques: TextureRect = $PanelAttaques/Selecteur1Attaques
@onready var selecteur_2_attaques: TextureRect = $PanelAttaques/Selecteur2Attaques
@onready var selecteur_3_attaques: TextureRect = $PanelAttaques/Selecteur3Attaques
@onready var selecteur_4_attaques: TextureRect = $PanelAttaques/Selecteur4Attaques
@onready var bouton_1_attaques: Button = $PanelAttaques/Bouton1Attaques
@onready var bouton_2_attaques: Button = $PanelAttaques/Bouton2Attaques
@onready var bouton_3_attaques: Button = $PanelAttaques/Bouton3Attaques
@onready var bouton_4_attaques: Button = $PanelAttaques/Bouton4Attaques


var attaque_selectionnee: CapaciteData = null
var fiche_actuelle: Panel

func _ready() -> void:
	print("ready resume")
	instance = self
	visible = false
	bouton_fermer.pressed.connect(fermer)

func ouvrir(poke: PokemonInstance):
	print("ouvrir resume")
	visible = true
	actualiser_memo(poke)
	bouton_stat.pressed.connect(func(): actualiser_stats(poke))
	bouton_memo.pressed.connect(func(): actualiser_memo(poke))
	bouton_attaques.pressed.connect(func(): actualiser_attaques(poke))

func fermer():
	visible = false

func actualiser_memo(poke: PokemonInstance):
	if poke.est_shiny:
		icone_poke.texture = poke.espece.sprite_front_shiny
	else:
		icone_poke.texture = poke.espece.sprite_front
	label_nom_poke.text = poke.nom
	if poke.genre == PokemonInstance.Genre.FEMELLE:
		icone_genre_poke.texture = load("res://Asset/Interface/Resume/Gender_female.tres")
	elif poke.genre == PokemonInstance.Genre.MALE:
		icone_genre_poke.texture = load("res://Asset/Interface/Resume/Gender_male.tres")
	else:
		icone_genre_poke.texture = load("res://Asset/Interface/Resume/Gender_none.tres")
	label_nom_poke_memo.text = poke.espece.nom
	label_numero_poke_memo.text = str(poke.espece.id_pokedex)
	label_niveau_poke_memo.text = str(poke.niveau)
	var types = poke.espece.PokemonType
	match poke.espece.types[0]:
		types.NORMAL: icone_type_poke_memo.texture = load("res://Asset/Interface/Types/Normal.tres")
		types.FEU: icone_type_poke_memo.texture = load("res://Asset/Interface/Types/Feu.tres")
		types.EAU: icone_type_poke_memo.texture = load("res://Asset/Interface/Types/Eau.tres")
		types.PLANTE: icone_type_poke_memo.texture = load("res://Asset/Interface/Types/Plante.tres")
		types.ELECTRIK: icone_type_poke_memo.texture = load("res://Asset/Interface/Types/Electr.tres")
		types.GLACE: icone_type_poke_memo.texture = load("res://Asset/Interface/Types/Glace.tres")
		types.COMBAT: icone_type_poke_memo.texture = load("res://Asset/Interface/Types/Combat.tres")
		types.POISON: icone_type_poke_memo.texture = load("res://Asset/Interface/Types/Poison.tres")
		types.SOL: icone_type_poke_memo.texture = load("res://Asset/Interface/Types/Sol.tres")
		types.VOL: icone_type_poke_memo.texture = load("res://Asset/Interface/Types/Vol.tres")
		types.PSY: icone_type_poke_memo.texture = load("res://Asset/Interface/Types/Psy.tres")
		types.INSECTE: icone_type_poke_memo.texture = load("res://Asset/Interface/Types/Insect.tres")
		types.ROCHE: icone_type_poke_memo.texture = load("res://Asset/Interface/Types/Roche.tres")
		types.SPECTRE: icone_type_poke_memo.texture = load("res://Asset/Interface/Types/Spectr.tres")
		types.DRAGON: icone_type_poke_memo.texture = load("res://Asset/Interface/Types/Dragon.tres")
		types.TENEBRES: icone_type_poke_memo.texture = load("res://Asset/Interface/Types/Tenebr.tres")
		types.ACIER: icone_type_poke_memo.texture = load("res://Asset/Interface/Types/Acier.tres")
		types.FEE: icone_type_poke_memo.texture = load("res://Asset/Interface/Types/Fee.tres")
	if poke.espece.types.size() == 2:
		match poke.espece.types[1]:
			types.NORMAL: icone_type_poke_memo_2.texture = load("res://Asset/Interface/Types/Normal.tres")
			types.FEU: icone_type_poke_memo_2.texture = load("res://Asset/Interface/Types/Feu.tres")
			types.EAU: icone_type_poke_memo_2.texture = load("res://Asset/Interface/Types/Eau.tres")
			types.PLANTE: icone_type_poke_memo_2.texture = load("res://Asset/Interface/Types/Plante.tres")
			types.ELECTRIK: icone_type_poke_memo_2.texture = load("res://Asset/Interface/Types/Electr.tres")
			types.GLACE: icone_type_poke_memo_2.texture = load("res://Asset/Interface/Types/Glace.tres")
			types.COMBAT: icone_type_poke_memo_2.texture = load("res://Asset/Interface/Types/Combat.tres")
			types.POISON: icone_type_poke_memo_2.texture = load("res://Asset/Interface/Types/Poison.tres")
			types.SOL: icone_type_poke_memo_2.texture = load("res://Asset/Interface/Types/Sol.tres")
			types.VOL: icone_type_poke_memo_2.texture = load("res://Asset/Interface/Types/Vol.tres")
			types.PSY: icone_type_poke_memo_2.texture = load("res://Asset/Interface/Types/Psy.tres")
			types.INSECTE: icone_type_poke_memo_2.texture = load("res://Asset/Interface/Types/Insect.tres")
			types.ROCHE: icone_type_poke_memo_2.texture = load("res://Asset/Interface/Types/Roche.tres")
			types.SPECTRE: icone_type_poke_memo_2.texture = load("res://Asset/Interface/Types/Spectr.tres")
			types.DRAGON: icone_type_poke_memo_2.texture = load("res://Asset/Interface/Types/Dragon.tres")
			types.TENEBRES: icone_type_poke_memo_2.texture = load("res://Asset/Interface/Types/Tenebr.tres")
			types.ACIER: icone_type_poke_memo_2.texture = load("res://Asset/Interface/Types/Acier.tres")
			types.FEE: icone_type_poke_memo_2.texture = load("res://Asset/Interface/Types/Fee.tres")
	else:
		icone_type_poke_memo_2.texture = null
	label_date_memo.text = "Rencontré au N." + str(poke.niveau_de_capture) + " le " + poke.date_capture + "."
	label_provenance_memo.text = "Provenance: " + poke.lieu_capture + ", UNOVA."
	barre_pv_memo.max_value = poke.stats_max["pv"]
	barre_pv_memo.value = poke.pv_actuels
	var ratio = float(poke.pv_actuels) / float(poke.stats_max["pv"])
	if ratio > 0.5: barre_pv_memo.texture_progress = load("res://Asset/Interface/Equipe/Barres de PV/barre_de_pv_verte.tres")
	elif ratio > 0.2: barre_pv_memo.texture_progress = load("res://Asset/Interface/Equipe/Barres de PV/barre_de_pv_jaune.tres")
	else: barre_pv_memo.texture_progress = load("res://Asset/Interface/Equipe/Barres de PV/barre_de_pv_rouge.tres")
	label_do_poke_memo.text = poke.dresseur_d_origine
	label_points_exp_poke_memo.text = str(poke.xp_actuelle)
	label_numero_id_poke_memo.text = poke.id_unique
	if poke.niveau == 100:
		label_niveau_suivant_poke_memo.text = "Niveau Max."
	else:
		label_niveau_suivant_poke_memo.text = str(poke.get_xp_manquante())
	icone_objet_poke_memo.texture = poke.objet_tenu.icone
	visible = true
	panel_stats.visible = false
	panel_attaques.visible = false
	panel_memo.visible = true

func actualiser_stats(poke: PokemonInstance):
	label_nature_stat.text = poke.nature.nom + " de nature."
	var stats = ModifStat.Stat
	label_attaque_stat.text = "Attaque"
	label_defense_stat.text = "Défense"
	label_attaque_spe_stat.text = "Atq. Spé."
	label_defense_spe_stat.text = "Déf. Spé."
	label_vitesse_stat.text = "Vitesse"
	match poke.nature.stat_moins:
		stats.ATTAQUE:
			label_attaque_stat.text += "-"
		stats.DEFENSE:
			label_defense_stat.text += "-"
		stats.ATTAQUE_SPE:
			label_attaque_spe_stat.text += "-"
		stats.DEFENSE_SPE:
			label_defense_spe_stat.text += "-"
		stats.VITESSE:
			label_vitesse_stat.text += "-"
		stats.AUCUNE:
			pass
	match poke.nature.stat_plus:
		stats.ATTAQUE:
			label_attaque_stat.text += "+"
		stats.DEFENSE:
			label_defense_stat.text += "+"
		stats.ATTAQUE_SPE:
			label_attaque_spe_stat.text += "+"
		stats.DEFENSE_SPE:
			label_defense_spe_stat.text += "+"
		stats.VITESSE:
			label_vitesse_stat.text += "+"
		stats.AUCUNE:
			pass
	label_nature_stat.text = poke.nature.nom + " de nature."
	label_pv_poke_stat.text = str(poke.pv_actuels) + "/" + str(int(poke.stats_max["pv"]))
	label_attaque_poke_stat.text = str(int(poke.stats_max["atq"]))
	label_defense_poke_stat.text = str(int(poke.stats_max["def"]))
	label_attaque_spe_poke_stat.text = str(int(poke.stats_max["atq_spe"]))
	label_defense_spe_poke_stat.text = str(int(poke.stats_max["def_spe"]))
	label_vitesse_poke_stat.text = str(int(poke.stats_max["vit"]))
	label_talent_poke_stat.text = poke.talent_naturel.nom
	label_description_talent_stat.text = poke.talent_naturel.description
	panel_memo.visible = false
	panel_attaques.visible = false
	panel_stats.visible = true

func actualiser_attaques(poke: PokemonInstance):
	attaque_selectionnee = load(poke.capacites[0]["data"])
	var types = poke.espece.PokemonType
	match attaque_selectionnee.type:
		types.NORMAL: icone_type_attaques.texture = load("res://Asset/Interface/Types/Normal.tres")
		types.FEU: icone_type_attaques.texture = load("res://Asset/Interface/Types/Feu.tres")
		types.EAU: icone_type_attaques.texture = load("res://Asset/Interface/Types/Eau.tres")
		types.PLANTE: icone_type_attaques.texture = load("res://Asset/Interface/Types/Plante.tres")
		types.ELECTRIK: icone_type_attaques.texture = load("res://Asset/Interface/Types/Electr.tres")
		types.GLACE: icone_type_attaques.texture = load("res://Asset/Interface/Types/Glace.tres")
		types.COMBAT: icone_type_attaques.texture = load("res://Asset/Interface/Types/Combat.tres")
		types.POISON: icone_type_attaques.texture = load("res://Asset/Interface/Types/Poison.tres")
		types.SOL: icone_type_attaques.texture = load("res://Asset/Interface/Types/Sol.tres")
		types.VOL: icone_type_attaques.texture = load("res://Asset/Interface/Types/Vol.tres")
		types.PSY: icone_type_attaques.texture = load("res://Asset/Interface/Types/Psy.tres")
		types.INSECTE: icone_type_attaques.texture = load("res://Asset/Interface/Types/Insect.tres")
		types.ROCHE: icone_type_attaques.texture = load("res://Asset/Interface/Types/Roche.tres")
		types.SPECTRE: icone_type_attaques.texture = load("res://Asset/Interface/Types/Spectr.tres")
		types.DRAGON: icone_type_attaques.texture = load("res://Asset/Interface/Types/Dragon.tres")
		types.TENEBRES: icone_type_attaques.texture = load("res://Asset/Interface/Types/Tenebr.tres")
		types.ACIER: icone_type_attaques.texture = load("res://Asset/Interface/Types/Acier.tres")
		types.FEE: icone_type_attaques.texture = load("res://Asset/Interface/Types/Fee.tres")
	var categories = CapaciteData.Categorie
	match attaque_selectionnee.categorie:
		categories.PHYSIQUE: icone_categorie_attaques.texture = load("res://Asset/Interface/Catégories/Physique.tres")
		categories.SPECIALE: icone_categorie_attaques.texture = load("res://Asset/Interface/Catégories/Spéciale.tres")
		categories.STATUT: icone_categorie_attaques.texture = load("res://Asset/Interface/Catégories/Statut.tres")
	if attaque_selectionnee.puissance == 0:
		label_puissance_poke_attaques.text = "---"
	else:
		label_puissance_poke_attaques.text = str(attaque_selectionnee.puissance)
	if attaque_selectionnee.precision == 0:
		label_precision_poke_attaques.text = "---"
	else:
		label_precision_poke_attaques.text = str(attaque_selectionnee.precision)
	label_descripton_poke_attaques.text = attaque_selectionnee.description
	selecteur_1_attaques.visible = true
	selecteur_2_attaques.visible = false
	selecteur_3_attaques.visible = false
	selecteur_4_attaques.visible = false
	bouton_1_attaques.pressed.connect(func(): actualiser_attaque_selectionnee_attaques(0, poke))
	var type_attaque_1 = load(poke.capacites[0]["data"]).type
	match type_attaque_1:
		types.NORMAL: icone_type_1_attaques.texture = load("res://Asset/Interface/Types/Normal.tres")
		types.FEU: icone_type_1_attaques.texture = load("res://Asset/Interface/Types/Feu.tres")
		types.EAU: icone_type_1_attaques.texture = load("res://Asset/Interface/Types/Eau.tres")
		types.PLANTE: icone_type_1_attaques.texture = load("res://Asset/Interface/Types/Plante.tres")
		types.ELECTRIK: icone_type_1_attaques.texture = load("res://Asset/Interface/Types/Electr.tres")
		types.GLACE: icone_type_1_attaques.texture = load("res://Asset/Interface/Types/Glace.tres")
		types.COMBAT: icone_type_1_attaques.texture = load("res://Asset/Interface/Types/Combat.tres")
		types.POISON: icone_type_1_attaques.texture = load("res://Asset/Interface/Types/Poison.tres")
		types.SOL: icone_type_1_attaques.texture = load("res://Asset/Interface/Types/Sol.tres")
		types.VOL: icone_type_1_attaques.texture = load("res://Asset/Interface/Types/Vol.tres")
		types.PSY: icone_type_1_attaques.texture = load("res://Asset/Interface/Types/Psy.tres")
		types.INSECTE: icone_type_1_attaques.texture = load("res://Asset/Interface/Types/Insect.tres")
		types.ROCHE: icone_type_1_attaques.texture = load("res://Asset/Interface/Types/Roche.tres")
		types.SPECTRE: icone_type_1_attaques.texture = load("res://Asset/Interface/Types/Spectr.tres")
		types.DRAGON: icone_type_1_attaques.texture = load("res://Asset/Interface/Types/Dragon.tres")
		types.TENEBRES: icone_type_1_attaques.texture = load("res://Asset/Interface/Types/Tenebr.tres")
		types.ACIER: icone_type_1_attaques.texture = load("res://Asset/Interface/Types/Acier.tres")
		types.FEE: icone_type_1_attaques.texture = load("res://Asset/Interface/Types/Fee.tres")
	label_nom_attaque_1_attaques.text = load(poke.capacites[0]["data"]).nom
	label_pp_1_poke_attaques.text = str(int(poke.capacites[0]["pp"])) + "/" + str(int(poke.capacites[0]["pp_max"]))
	if poke.capacites.size() >= 2:
		var type_attaque_2 = load(poke.capacites[1]["data"]).type
		match type_attaque_2:
			types.NORMAL: icone_type_2_attaques.texture = load("res://Asset/Interface/Types/Normal.tres")
			types.FEU: icone_type_2_attaques.texture = load("res://Asset/Interface/Types/Feu.tres")
			types.EAU: icone_type_2_attaques.texture = load("res://Asset/Interface/Types/Eau.tres")
			types.PLANTE: icone_type_2_attaques.texture = load("res://Asset/Interface/Types/Plante.tres")
			types.ELECTRIK: icone_type_2_attaques.texture = load("res://Asset/Interface/Types/Electr.tres")
			types.GLACE: icone_type_2_attaques.texture = load("res://Asset/Interface/Types/Glace.tres")
			types.COMBAT: icone_type_2_attaques.texture = load("res://Asset/Interface/Types/Combat.tres")
			types.POISON: icone_type_2_attaques.texture = load("res://Asset/Interface/Types/Poison.tres")
			types.SOL: icone_type_2_attaques.texture = load("res://Asset/Interface/Types/Sol.tres")
			types.VOL: icone_type_2_attaques.texture = load("res://Asset/Interface/Types/Vol.tres")
			types.PSY: icone_type_2_attaques.texture = load("res://Asset/Interface/Types/Psy.tres")
			types.INSECTE: icone_type_2_attaques.texture = load("res://Asset/Interface/Types/Insect.tres")
			types.ROCHE: icone_type_2_attaques.texture = load("res://Asset/Interface/Types/Roche.tres")
			types.SPECTRE: icone_type_2_attaques.texture = load("res://Asset/Interface/Types/Spectr.tres")
			types.DRAGON: icone_type_2_attaques.texture = load("res://Asset/Interface/Types/Dragon.tres")
			types.TENEBRES: icone_type_2_attaques.texture = load("res://Asset/Interface/Types/Tenebr.tres")
			types.ACIER: icone_type_2_attaques.texture = load("res://Asset/Interface/Types/Acier.tres")
			types.FEE: icone_type_2_attaques.texture = load("res://Asset/Interface/Types/Fee.tres")
		label_nom_attaque_2_attaques.text = load(poke.capacites[1]["data"]).nom
		label_pp_2_poke_attaques.text = str(int(poke.capacites[1]["pp"])) + "/" + str(int(poke.capacites[1]["pp_max"]))
		bouton_2_attaques.disabled = false
		bouton_2_attaques.pressed.connect(func(): actualiser_attaque_selectionnee_attaques(1, poke))
	else:
		icone_type_2_attaques.texture = null
		label_nom_attaque_2_attaques.text = ""
		label_pp_2_poke_attaques.text = ""
		bouton_2_attaques.disabled = true
	if poke.capacites.size() >= 3:
		var type_attaque_3 = load(poke.capacites[2]["data"]).type
		match type_attaque_3:
			types.NORMAL: icone_type_3_attaques.texture = load("res://Asset/Interface/Types/Normal.tres")
			types.FEU: icone_type_3_attaques.texture = load("res://Asset/Interface/Types/Feu.tres")
			types.EAU: icone_type_3_attaques.texture = load("res://Asset/Interface/Types/Eau.tres")
			types.PLANTE: icone_type_3_attaques.texture = load("res://Asset/Interface/Types/Plante.tres")
			types.ELECTRIK: icone_type_3_attaques.texture = load("res://Asset/Interface/Types/Electr.tres")
			types.GLACE: icone_type_3_attaques.texture = load("res://Asset/Interface/Types/Glace.tres")
			types.COMBAT: icone_type_3_attaques.texture = load("res://Asset/Interface/Types/Combat.tres")
			types.POISON: icone_type_3_attaques.texture = load("res://Asset/Interface/Types/Poison.tres")
			types.SOL: icone_type_3_attaques.texture = load("res://Asset/Interface/Types/Sol.tres")
			types.VOL: icone_type_3_attaques.texture = load("res://Asset/Interface/Types/Vol.tres")
			types.PSY: icone_type_3_attaques.texture = load("res://Asset/Interface/Types/Psy.tres")
			types.INSECTE: icone_type_3_attaques.texture = load("res://Asset/Interface/Types/Insect.tres")
			types.ROCHE: icone_type_3_attaques.texture = load("res://Asset/Interface/Types/Roche.tres")
			types.SPECTRE: icone_type_3_attaques.texture = load("res://Asset/Interface/Types/Spectr.tres")
			types.DRAGON: icone_type_3_attaques.texture = load("res://Asset/Interface/Types/Dragon.tres")
			types.TENEBRES: icone_type_3_attaques.texture = load("res://Asset/Interface/Types/Tenebr.tres")
			types.ACIER: icone_type_3_attaques.texture = load("res://Asset/Interface/Types/Acier.tres")
			types.FEE: icone_type_3_attaques.texture = load("res://Asset/Interface/Types/Fee.tres")
		label_nom_attaque_3_attaques.text = load(poke.capacites[2]["data"]).nom
		label_pp_3_poke_attaques.text = str(int(poke.capacites[2]["pp"])) + "/" + str(int(poke.capacites[2]["pp_max"]))
		bouton_3_attaques.disabled = false
		bouton_3_attaques.pressed.connect(func(): actualiser_attaque_selectionnee_attaques(2, poke))
	else:
		icone_type_3_attaques.texture = null
		label_nom_attaque_3_attaques.text = ""
		label_pp_3_poke_attaques.text = ""
		bouton_3_attaques.disabled = true
	if poke.capacites.size() >= 4:
		var type_attaque_4 = load(poke.capacites[3]["data"]).type
		match type_attaque_4:
			types.NORMAL: icone_type_4_attaques.texture = load("res://Asset/Interface/Types/Normal.tres")
			types.FEU: icone_type_4_attaques.texture = load("res://Asset/Interface/Types/Feu.tres")
			types.EAU: icone_type_4_attaques.texture = load("res://Asset/Interface/Types/Eau.tres")
			types.PLANTE: icone_type_4_attaques.texture = load("res://Asset/Interface/Types/Plante.tres")
			types.ELECTRIK: icone_type_4_attaques.texture = load("res://Asset/Interface/Types/Electr.tres")
			types.GLACE: icone_type_4_attaques.texture = load("res://Asset/Interface/Types/Glace.tres")
			types.COMBAT: icone_type_4_attaques.texture = load("res://Asset/Interface/Types/Combat.tres")
			types.POISON: icone_type_4_attaques.texture = load("res://Asset/Interface/Types/Poison.tres")
			types.SOL: icone_type_4_attaques.texture = load("res://Asset/Interface/Types/Sol.tres")
			types.VOL: icone_type_4_attaques.texture = load("res://Asset/Interface/Types/Vol.tres")
			types.PSY: icone_type_4_attaques.texture = load("res://Asset/Interface/Types/Psy.tres")
			types.INSECTE: icone_type_4_attaques.texture = load("res://Asset/Interface/Types/Insect.tres")
			types.ROCHE: icone_type_4_attaques.texture = load("res://Asset/Interface/Types/Roche.tres")
			types.SPECTRE: icone_type_4_attaques.texture = load("res://Asset/Interface/Types/Spectr.tres")
			types.DRAGON: icone_type_4_attaques.texture = load("res://Asset/Interface/Types/Dragon.tres")
			types.TENEBRES: icone_type_4_attaques.texture = load("res://Asset/Interface/Types/Tenebr.tres")
			types.ACIER: icone_type_4_attaques.texture = load("res://Asset/Interface/Types/Acier.tres")
			types.FEE: icone_type_4_attaques.texture = load("res://Asset/Interface/Types/Fee.tres")
		label_nom_attaque_4_attaques.text = load(poke.capacites[3]["data"]).nom
		label_pp_4_poke_attaques.text = str(int(poke.capacites[3]["pp"])) + "/" + str(int(poke.capacites[3]["pp_max"]))
		bouton_4_attaques.disabled = false
		bouton_4_attaques.pressed.connect(func(): actualiser_attaque_selectionnee_attaques(3, poke))
	else:
		icone_type_4_attaques.texture = null
		label_nom_attaque_4_attaques.text = ""
		label_pp_4_poke_attaques.text = ""
		bouton_4_attaques.disabled = true
	panel_memo.visible = false
	panel_stats.visible = false
	panel_attaques.visible = true

func actualiser_attaque_selectionnee_attaques(numero: int, poke: PokemonInstance):
	attaque_selectionnee = load(poke.capacites[numero]["data"])
	var types = poke.espece.PokemonType
	match attaque_selectionnee.type:
		types.NORMAL: icone_type_attaques.texture = load("res://Asset/Interface/Types/Normal.tres")
		types.FEU: icone_type_attaques.texture = load("res://Asset/Interface/Types/Feu.tres")
		types.EAU: icone_type_attaques.texture = load("res://Asset/Interface/Types/Eau.tres")
		types.PLANTE: icone_type_attaques.texture = load("res://Asset/Interface/Types/Plante.tres")
		types.ELECTRIK: icone_type_attaques.texture = load("res://Asset/Interface/Types/Electr.tres")
		types.GLACE: icone_type_attaques.texture = load("res://Asset/Interface/Types/Glace.tres")
		types.COMBAT: icone_type_attaques.texture = load("res://Asset/Interface/Types/Combat.tres")
		types.POISON: icone_type_attaques.texture = load("res://Asset/Interface/Types/Poison.tres")
		types.SOL: icone_type_attaques.texture = load("res://Asset/Interface/Types/Sol.tres")
		types.VOL: icone_type_attaques.texture = load("res://Asset/Interface/Types/Vol.tres")
		types.PSY: icone_type_attaques.texture = load("res://Asset/Interface/Types/Psy.tres")
		types.INSECTE: icone_type_attaques.texture = load("res://Asset/Interface/Types/Insect.tres")
		types.ROCHE: icone_type_attaques.texture = load("res://Asset/Interface/Types/Roche.tres")
		types.SPECTRE: icone_type_attaques.texture = load("res://Asset/Interface/Types/Spectr.tres")
		types.DRAGON: icone_type_attaques.texture = load("res://Asset/Interface/Types/Dragon.tres")
		types.TENEBRES: icone_type_attaques.texture = load("res://Asset/Interface/Types/Tenebr.tres")
		types.ACIER: icone_type_attaques.texture = load("res://Asset/Interface/Types/Acier.tres")
		types.FEE: icone_type_attaques.texture = load("res://Asset/Interface/Types/Fee.tres")
	var categories = CapaciteData.Categorie
	match attaque_selectionnee.categorie:
		categories.PHYSIQUE: icone_categorie_attaques.texture = load("res://Asset/Interface/Catégories/Physique.tres")
		categories.SPECIALE: icone_categorie_attaques.texture = load("res://Asset/Interface/Catégories/Spéciale.tres")
		categories.STATUT: icone_categorie_attaques.texture = load("res://Asset/Interface/Catégories/Statut.tres")
	if attaque_selectionnee.puissance == 0:
		label_puissance_poke_attaques.text = "---"
	else:
		label_puissance_poke_attaques.text = str(attaque_selectionnee.puissance)
	if attaque_selectionnee.precision == 0:
		label_precision_poke_attaques.text = "---"
	else:
		label_precision_poke_attaques.text = str(attaque_selectionnee.precision)
	label_descripton_poke_attaques.text = attaque_selectionnee.description
	match numero:
		0:
			selecteur_1_attaques.visible = true
			selecteur_2_attaques.visible = false
			selecteur_3_attaques.visible = false
			selecteur_4_attaques.visible = false
		1:
			selecteur_1_attaques.visible = false
			selecteur_2_attaques.visible = true
			selecteur_3_attaques.visible = false
			selecteur_4_attaques.visible = false
		2:
			selecteur_1_attaques.visible = false
			selecteur_2_attaques.visible = false
			selecteur_3_attaques.visible = true
			selecteur_4_attaques.visible = false
		3:
			selecteur_1_attaques.visible = false
			selecteur_2_attaques.visible = false
			selecteur_3_attaques.visible = false
			selecteur_4_attaques.visible = true

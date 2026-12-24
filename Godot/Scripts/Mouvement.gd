extends Node

@onready var Joueur: CharacterBody2D = $".."
@onready var anim = $"../AnimatedSprite2D"
@onready var ray = $"../RayCast2D"

var est_en_marche = false
var collision_detectee = false
var taille_case = 32
var derniere_direction = Vector2.ZERO
var derniere_pos_envoyee: Vector2 = Vector2.ZERO
var timer_mmo: float = 0.0
# --- VARIABLES SAUT DE BORDURE ---
var est_en_train_de_sauter: bool = false
var progression_saut: float = 0.0
var position_depart_saut: Vector2
var hauteur_saut: float = 24.0

func _ready() -> void:
	ray = get_node("../CollisionRayCast2D")
	if ray:
		ray.collision_detectee.connect(_on_collision_maj)

func _physics_process(delta):
	timer_mmo += delta
	if timer_mmo >= 0.1:
		# On n'envoie que si on a bougé de plus d'1 pixel
		if Joueur.global_position.distance_to(derniere_pos_envoyee) > 1.0:
			var dir_text = _calculer_direction_string(derniere_direction)
			var anim_nom = "marche" if est_en_marche else "idle"
		
			MultiplayerManager.diffuser_notre_mouvement(Joueur.global_position, dir_text, anim_nom)
			derniere_pos_envoyee = Joueur.global_position
		timer_mmo = 0.0

func ecouter_input_continu(vecteur) :
	if est_en_marche : return
	
	if vecteur !=derniere_direction:
		jouer_animation_turn(vecteur)
		derniere_direction = vecteur
		await get_tree().create_timer(0.05).timeout
	
	tenter_deplacement(vecteur)
	
func tenter_deplacement(vecteur):
	if est_en_marche or est_en_train_de_sauter: return
	derniere_direction = vecteur
	
	if ray:
		ray.target_position = vecteur * taille_case
		ray.force_raycast_update()
		
		if not ray.is_colliding():
			marcher(vecteur)
		else:
			var collision = ray.get_collider()
			if collision is TileMapLayer:
				if verifier_si_rebord(vecteur, collision):
					sauter(vecteur)
					return
			jouer_animation_marche(vecteur)
			if not SoundManager.son_en_ecoute:
				SoundManager.play_sfx(SoundManager.bump)
	else:
		marcher(vecteur)
	
func verifier_si_rebord(vecteur, tilemap_layer):
	var pos_collision = ray.get_collision_point() - (ray.get_collision_normal() * 4)
	var coords = tilemap_layer.local_to_map(tilemap_layer.to_local(pos_collision))
	var data = tilemap_layer.get_cell_tile_data(coords)
	
	if data:
		var type_rebord = data.get_custom_data("ledge")
		if (type_rebord == "bas" and vecteur == Vector2.DOWN) or \
		   (type_rebord == "haut" and vecteur == Vector2.UP) or \
		   (type_rebord == "gauche" and vecteur == Vector2.LEFT) or \
		   (type_rebord == "droite" and vecteur == Vector2.RIGHT):
			return true
	return false

func sauter(vecteur):
	est_en_train_de_sauter = true
	est_en_marche = true
	jouer_animation_marche(vecteur)
	
	var destination = Joueur.position + (vecteur * taille_case * 2)
	var temps_saut = 0.4
	
	var tween = create_tween().set_parallel(true)
	
	tween.tween_property(Joueur, "position", destination, temps_saut)
	
	var tween_arc = create_tween()
	tween_arc.tween_property(anim, "position:y", -hauteur_saut, temps_saut / 2.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween_arc.tween_property(anim, "position:y", 6, temps_saut / 2.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	
	SoundManager.play_me(SoundManager.jump)
	
	await tween.finished
	est_en_train_de_sauter = false
	est_en_marche = false

func verifier_hautes_herbes():
	var scene_actuelle = get_tree().current_scene
	if not scene_actuelle: return
	var donnees_map = null
	if scene_actuelle.get_script() and scene_actuelle.get_script() == DonneesMap:
		donnees_map = scene_actuelle
	if not donnees_map:
		return
	for noeud in scene_actuelle.get_children():
		for enfant in noeud.get_children():
			if enfant is TileMapLayer:
				var tilemap: TileMapLayer = enfant
				if tilemap.tile_set and tilemap.tile_set.get_custom_data_layers_count() > 0:
					var coords = tilemap.local_to_map(tilemap.to_local(Joueur.global_position))
					coords = Vector2(coords.x, coords.y + 1)
					var data = tilemap.get_cell_tile_data(coords)
					if data:
						var valeur_herbes = data.get_custom_data("hautes_herbes")
						if valeur_herbes != null and int(valeur_herbes) > 0:
							tenter_apparition_sauvage(donnees_map, int(valeur_herbes))
							return

func tenter_apparition_sauvage(donnees_map: DonneesMap, id_table: int):
	if not "tables_rencontres" in donnees_map: return
	var table_cible: TableRencontreData = null
	for table in donnees_map.tables_rencontres:
		if table and table.id_table == id_table:
			table_cible = table
			break
	if not table_cible or table_cible.slots.is_empty(): return
	var jet_de_de = randf_range(0.0, 100.0)
	var cumul = 0.0
	for slot in table_cible.slots:
		if not slot: continue
		cumul += slot.pourcentage
		if jet_de_de <= cumul:
			var espece = slot.pokemon
			var niveau = randi_range(slot.niveau_min, slot.niveau_max)
			if espece:
				declencher_combat_sauvage(espece, niveau)
			break

func declencher_combat_sauvage(espece: PokemonEspece, niveau: int):
	est_en_marche = true
	await Global.preparer_combat_sauvage(espece, niveau, Joueur.global_position)
	OS.set_environment("POS_JOUEUR_X", str(Joueur.global_position.x))
	OS.set_environment("POS_JOUEUR_Y", str(Joueur.global_position.y))
	OS.set_environment("DIRECTION_ARRIVEE", _calculer_direction_string(derniere_direction))
	await CompteurRencontre.instance.actualiser(espece)
	get_tree().change_scene_to_file("res://Scenes/Interfaces/SceneCombat.tscn")

func _on_collision_maj(est_bloque):
	collision_detectee = est_bloque

func marcher(vecteur):
	var suiveur = get_tree().current_scene.find_child("PokemonSuiveur", true, false)
	var position_avant_pas = Joueur.global_position
	var dir_str = _calculer_direction_string(vecteur)
	est_en_marche = true
	jouer_animation_marche(vecteur)
	var destination = Joueur.position + (vecteur * taille_case)
	var tween = create_tween()
	tween.tween_property(Joueur, "position", destination, 0.20)
	if suiveur:
		suiveur.se_deplacer_vers(position_avant_pas, dir_str)
		suiveur.visible = true
	await tween.finished
	est_en_marche = false
	verifier_hautes_herbes()

func est_a_l_arret():
	if est_en_marche : return
	if derniere_direction.y < 0: anim.play("idle haut")
	elif derniere_direction.y > 0: anim.play("idle bas")
	elif derniere_direction.x < 0: anim.play("idle gauche")
	elif derniere_direction.x > 0: anim.play("idle droite")

func jouer_animation_marche(v):
	if v.y < 0: anim.play("marche haut")
	elif v.y > 0: anim.play("marche bas")
	elif v.x < 0: anim.play("marche gauche")
	elif v.x > 0: anim.play("marche droite")

func jouer_animation_turn(v):
	if v.y < 0: anim.play("turn haut")
	elif v.y > 0: anim.play("turn bas")
	elif v.x < 0: anim.play("turn gauche")
	elif v.x > 0: anim.play("turn droite")

func _calculer_direction_string(direction: Vector2) -> String:
	if direction.y < 0: return "haut"
	elif direction.y > 0: return "bas"
	elif direction.x < 0: return "gauche"
	elif direction.x > 0: return "droite"
	return "bas" # Direction par défaut

func jouer_animation_cinematique(nom_animation: String):
	print("🎬 Lancement de l'animation : ", nom_animation)
	if not anim.sprite_frames.has_animation(nom_animation):
		print("❌ ERREUR : L'animation '", nom_animation, "' n'existe pas !")
		return
	anim.play(nom_animation)
	var est_une_boucle = anim.sprite_frames.get_animation_loop(nom_animation)
	if not est_une_boucle:
		print("⏳ Animation unique détectée, attente du signal 'animation_finished'...")
		await anim.animation_finished
	else:
		await get_tree().process_frame
		print("🔄 Animation en boucle détectée, passage à la suite immédiat.")
	print("✅ Animation terminée !")

extends CharacterBody2D

var joueur_bloque: bool = false
var actions_deplacement = ["ui_left", "ui_right", "ui_up", "ui_down"]

signal spawn_termine

func _ready():
	joueur_bloque = true
	_bloquer_joueur(true)
	var global = get_tree().root.get_node_or_null("Global")
	if global:
		var anim = get_node("AnimatedSprite2D")
		var rival = get_tree().current_scene.find_child("PNJRival", true, false)
		if anim:
			if global.joueur_genre == "fille":
				anim.sprite_frames = load("res://Ressources/SpriteFrames/Joueur/joueur_fille_sprite_frames.tres")
				Global.personnage_actif.rival_genre = "garcon"
				if rival:
					var anim_rival = rival.get_node("Sprite")
					if anim_rival:
						anim_rival.sprite_frames = load("res://Ressources/SpriteFrames/PNJ/pnj_sprite_frames (rival_garcon).tres")
			else:
				anim.sprite_frames = load("res://Ressources/SpriteFrames/Joueur/joueur_garcon_sprite_frames.tres")
				Global.personnage_actif.rival_genre = "fille"
				if rival:
					var anim_rival = rival.get_node("Sprite")
					if anim_rival:
						anim_rival.sprite_frames = load("res://Ressources/SpriteFrames/PNJ/pnj_sprite_frames (rival_fille).tres")
			anim.play("idle bas")
	await get_tree().process_frame
	if MessageManagerUI.instance:
		MessageManagerUI.instance.dialogue_ferme.connect(_on_dialogue_ferme)
		
	var spawn_name = TransitionManager.prochain_spawn
	
	if spawn_name != "" and spawn_name != "POSITION_JOUEUR":
		await get_tree().process_frame
		await get_tree().process_frame
		
		var spawn_node = get_tree().current_scene.find_child(spawn_name, true, false)
		if spawn_node:
			global_position = spawn_node.global_position
			OS.set_environment("PROCHAIN_SPAWN", "")
			var mouvement = get_node("Mouvement")
			var dir_str = OS.get_environment("DIRECTION_ARRIVEE")
			if mouvement and dir_str != "":
				var dir_map = {"haut": Vector2(0,-1), "bas": Vector2(0,1), "gauche": Vector2(-1,0), "droite": Vector2(1,0)}
				mouvement.derniere_direction = dir_map[dir_str]
				mouvement.est_a_l_arret()
				OS.set_environment("DIRECTION_ARRIVEE", "")
	
	var spawn_pos = Vector2(float(int(OS.get_environment("POS_JOUEUR_X"))), float(int(OS.get_environment("POS_JOUEUR_Y"))))
	print(spawn_pos)
	
	if spawn_pos != Vector2(0.0, 0.0):
		await get_tree().process_frame
		await get_tree().process_frame
		
		global_position = spawn_pos
		OS.set_environment("POS_JOUEUR_X", "")
		OS.set_environment("POS_JOUEUR_Y", "")
		var mouvement = get_node("Mouvement")
		var dir_str = OS.get_environment("DIRECTION_ARRIVEE")
		if mouvement and dir_str != "":
			var dir_map = {"haut": Vector2(0,-1), "bas": Vector2(0,1), "gauche": Vector2(-1,0), "droite": Vector2(1,0)}
			mouvement.derniere_direction = dir_map[dir_str]
			mouvement.est_a_l_arret()
			OS.set_environment("DIRECTION_ARRIVEE", "")
		OS.set_environment("PROCHAIN_SPAWN", "")
	
	spawn_termine.emit()
	
	if TransitionManager._rect:
		var tween = create_tween()
		tween.tween_property(TransitionManager._rect, "color:a", 0.0, 0.3)
		await tween.finished
		if MessageManagerUI and MessageManagerUI.instance and MessageManagerUI.instance.dialogue_ouvert:
			joueur_bloque = true
			_bloquer_joueur(true)
		else:
			joueur_bloque = false
			_bloquer_joueur(false)
			print("bloquer false depuis _ready de joueur_logique")

func _input(event):
	if not event.is_action_pressed("bouton_a"): return
	if joueur_bloque: return
	if MessageManagerUI.instance and MessageManagerUI.instance.dialogue_ouvert: return
	
	var mouvement = get_node("Mouvement")
	if mouvement and mouvement.derniere_direction != Vector2.ZERO:
		$CollisionRayCast2D.target_position = mouvement.derniere_direction * 32
		$CollisionRayCast2D.force_raycast_update()
	
	if $CollisionRayCast2D.is_colliding():
		var cible = $CollisionRayCast2D.get_collider()
		print("Cible : ", cible)
		if cible is Area2D:
			cible = cible.get_parent()
		if cible is TileMapLayer:
			var space_state = get_world_2d().direct_space_state
			var query = PhysicsPointQueryParameters2D.new()
			query.position = global_position + mouvement.derniere_direction * 32
			query.collision_mask = 0xFFFFFFFF
			query.collide_with_areas = true
			query.collide_with_bodies = false
			var results = space_state.intersect_point(query)
			for r in results:
				if r.collider.get_parent().has_method("interagir"):
					r.collider.get_parent().interagir()
					return
		if cible.has_method("interagir"):
			get_viewport().set_input_as_handled()
			while Input.is_action_pressed("bouton_a"):
				await get_tree().process_frame
			cible.interagir()

func _on_dialogue_ferme():
	joueur_bloque = false
	_bloquer_joueur(false)
	print("bloquer false depuis  _on_dialogue_ferme() de joueur_logique")
	
func _bloquer_joueur(bloquer: bool):
	print("bloquer debut")
	var script_input = get_node_or_null("Input")
	if script_input:
		print("script input: bon")
		print("bloquer : ", bloquer)
		if bloquer == true:
			print("bloquer")
			script_input.set_process(false)
			script_input.set_process_unhandled_input(false)
			var mouvement_node = get_node("Mouvement")
			if mouvement_node:
				print("mouvement")
				mouvement_node.est_en_marche = false
				mouvement_node.est_a_l_arret()
		else:
			script_input.set_process(true)
			script_input.set_process_unhandled_input(true)
	print("bloquer fin")

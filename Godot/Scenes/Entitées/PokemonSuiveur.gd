extends CharacterBody2D
class_name PokemonSuiveur

@onready var anim = $AnimatedSprite2D

@export var decalage_pixels_haut: float = 0.0
@export var decalage_pixels_bas: float = 0.0
@export var decalage_pixels_droite: float = 0.0
@export var decalage_pixels_gauche: float = 0.0

var position_cible: Vector2
var est_en_marche: bool = false

func _ready():
	Global.equipe_changee.connect(actualiser_visuel)
	actualiser_visuel()
	position_cible = global_position
	collision_layer = 0
	collision_mask = 0
	visible = false

func _physics_process(_delta):
	if global_position.distance_to(position_cible) > 1.0:
		var dir = global_position.direction_to(position_cible)
		pass

func se_deplacer_vers(nouvelle_pos: Vector2, direction_joueur: String):
	position_cible = nouvelle_pos
	calculer_decalage(direction_joueur)
	est_en_marche = true
	anim.play("marche_" + direction_joueur)
	var tween = create_tween()
	tween.tween_property(self, "global_position", position_cible, 0.2).set_trans(Tween.TRANS_SINE)
	await tween.finished
	est_en_marche = false
	anim.play("idle_" + direction_joueur)

func actualiser_visuel():
	if Global.equipe_objets.size() > 0:
		var poke = Global.equipe_objets[0]
		anim.sprite_frames = poke.espece.get_sprite_frames_map(poke)
		visible = not poke.est_ko
	else:
		visible = false

func calculer_decalage(dir: String):
	match dir:
		"haut":
			position_cible.y += decalage_pixels_haut
		"bas":
			position_cible.y -= decalage_pixels_bas
		"droite":
			position_cible.x -= decalage_pixels_droite
		"gauche":
			position_cible.x += decalage_pixels_gauche

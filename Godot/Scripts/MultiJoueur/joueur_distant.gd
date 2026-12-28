extends CharacterBody2D
class_name JoueurDistant

@onready var label_pseudo: Label = $LabelPseudo
@onready var sprite = $AnimatedSprite2D

var pseudo: String = ""
var cible_position: Vector2 = Vector2.ZERO
var derniere_direction: String = "bas"
var derniere_activite: float = 0.0

func _ready():
	z_index = 10
	if has_node("AnimatedSprite2D"):
		$AnimatedSprite2D.visible = true
	print("Joueur distant instancié : ", pseudo)
	label_pseudo.text = pseudo
	cible_position = global_position
	# Forcer la désactivation des collisions pour ne pas bloquer le joueur local
	collision_layer = 0
	collision_mask = 0

func _physics_process(delta):
	# Sécurité : Si le joueur n'a rien envoyé depuis 6 secondes, il s'est déconnecté
	if Time.get_unix_time_from_system() - derniere_activite > 6.0:
		print("deconnexion de ", pseudo, " (Timeout)")
		queue_free()

# Appelée par le MultiplayerManager quand l'autre joueur bouge
func mettre_a_jour(nouvelle_pos: Vector2, direction: String, animation: String):
	derniere_activite = Time.get_unix_time_from_system()
	cible_position = nouvelle_pos
	derniere_direction = direction
	
	# On joue l'animation correspondante (marche_bas, idle_gauche, etc.)
	if sprite and sprite.has_method("play"):
		sprite.play(animation + " " + direction)
		print(animation + " " + direction)
	
	# On fait glisser le personnage en douceur vers sa nouvelle position
	var tween = create_tween()
	tween.tween_property(self, "global_position", cible_position, 0.15).set_trans(Tween.TRANS_LINEAR)

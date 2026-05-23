extends StaticBody2D

@onready var pos_coucher = $PositionCoucher
var joueur_dans_le_lit = false
var joueur_ref = null

func interagir():
	if not joueur_dans_le_lit:
		
	else:
		

func entrer_dans_lit():
	joueur_ref = get_tree().get_first_node_in_group("Joueur")
	if joueur_ref:
		joueur_dans_le_lit = true
		
		var mouvement = joueur_ref.get_node("Mouvement")
		var anim = joueur_ref.get_node("")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

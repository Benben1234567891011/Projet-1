extends CanvasLayer

var premier_selectionne: int = -1 # [+] Stocke l'index du 1er poke cliqué

func _ready():
	for i in range(6):
		var slot = get_node("Slots/Slot" + str(i))
		slot.p_index = i
		slot.pressed.connect(func(): _on_slot_clique(i))
	actualiser_interface()

func actualiser_interface():
	for i in range(6):
		var slot = get_node("Slots/Slot" + str(i))
		if i < Global.equipe_objets.size():
			slot.actualiser(Global.equipe_objets[i])
		else:
			slot.actualiser(null)

func _on_slot_clique(idx: int):
	if premier_selectionne == -1:
		if idx < Global.equipe_objets.size():
			premier_selectionne = idx
			print("Sélection : ", Global.equipe_objets[idx].nom)
	else:
		Global.permuter_pokemon_equipe(premier_selectionne, idx)
		premier_selectionne = -1
		actualiser_interface()

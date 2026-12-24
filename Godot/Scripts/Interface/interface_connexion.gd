extends CanvasLayer

class_name InterfaceConnexion

@onready var label: Label = $Label
@onready var line_edit: LineEdit = $LineEdit

static var instance: InterfaceConnexion

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	instance = self
	multiplayer.connected_to_server.connect(on_connected)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func fermer():
	visible = false

func on_connected():
	print("connecte")

func _on_button_creer_pressed() -> void:
	var peer = ENetMultiplayerPeer.new()
	var port = randi_range(1025, 65535)
	peer.create_server(port, 4)
	multiplayer.multiplayer_peer = peer
	label.text = port


var ADRESSE: String = "LocalHost"

func _on_button_joindre_pressed() -> void:
	var peer = ENetMultiplayerPeer.new()
	peer.create_client(ADRESSE, int(line_edit.text))
	multiplayer.multiplayer_peer = peer

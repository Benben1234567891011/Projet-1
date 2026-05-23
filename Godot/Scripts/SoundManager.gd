extends Node

var son_en_ecoute: bool = false
var bump = preload("res://Audio/bump.mp3")

func play_sfx(stream: AudioStream):
	if stream == null:
		return
	
	son_en_ecoute = true
	var player = AudioStreamPlayer.new()
	add_child(player)
	player.stream = stream
	player.bus = "SFX"
	
	player.play()
	
	player.finished.connect(func():
		player.queue_free()
		get_tree().create_timer(0.4).timeout.connect(func():
			son_en_ecoute = false
		)
	)

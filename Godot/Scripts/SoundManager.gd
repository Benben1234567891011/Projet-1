extends Node

func play_sfx(stream: AudioStream):
	if stream == null:
		return
	
	var player = AudioStreamPlayer.new()
	add_child(player)
	
	player.stream = stream
	player.bus = "SFX"
	player.play()
	
	player.finished.connect(func(): player.queue_free())

extends Node3D
@export var audio_stream_player: AudioStreamPlayer

func _ready() -> void:
	$CanvasLayer.process_mode = Node.PROCESS_MODE_ALWAYS
	$AudioStreamPlayer2.process_mode = Node.PROCESS_MODE_ALWAYS
	
func _process(delta: float) -> void:
	if not audio_stream_player.playing:
		audio_stream_player.play()
		
	if Global.escaped == true:
		get_tree()
		$CanvasLayer.visible = true
		$AudioStreamPlayer2.play()
		
		get_tree().paused = true
		
	
	get_tree().set_group("roofLight", "light_energy", 0.5 + Global.generatorsRunning)

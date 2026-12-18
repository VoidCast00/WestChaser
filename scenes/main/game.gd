extends Node3D
@export var audio_stream_player: AudioStreamPlayer

@export var label: Label
@export var label_2: Label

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
	if Global.nofifierShow == true:
		
		label.visible = true
		label.text = "I need " + Global.notifierText
		
	if Global.timer > 0:
		Global.timer -= delta
		
	else:
		Global.timer = 0
		label.visible = false
		
	label_2.text = "Generators: "+ str(Global.generatorsRunning) +"/3"
		
		
	if Global.generatorsRunning >= 3:
		get_tree().set_group("roofLight", "light_energy", 50)
	else:
		get_tree().set_group("roofLight", "light_energy", 1 + Global.generatorsRunning * 1)
		
	

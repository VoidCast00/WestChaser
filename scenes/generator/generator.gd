extends Node3D
var isPlayerIn = false
var isGeneratorRunning = false
@export var omni_light_3d: OmniLight3D
@export var first_after: OmniLight3D
@export var second_after: OmniLight3D
@export var trird_after: OmniLight3D
@export var audio_stream_player_3d: AudioStreamPlayer3D
var temp = false

func _ready() -> void:
	first_after.light_energy = 0
	second_after.light_energy = 0
	trird_after.light_energy = 0
	

func _process(delta: float) -> void:
	if isPlayerIn and not isGeneratorRunning and Input.is_action_just_pressed("interact") and Global.curItemName == "Canister":
		var target = Global.playerRef.interact_ray.get_collider()
		if target and target.is_in_group("interactable"):
			return

		isGeneratorRunning = true
		Global.generatorsRunning += 1
		Inventory.inventory[Inventory.selected_slot] = null
		Inventory.inventory_changed.emit()
		Inventory.select_slot(Inventory.selected_slot)

		first_after.light_energy = 2
		second_after.light_energy = 2
		trird_after.light_energy = 2
		
	if isPlayerIn and not isGeneratorRunning and Input.is_action_just_pressed("interact") and not Global.curItemName == "Canister" and Global.timer <= 0:
		Global.nofifierShow = true
		Global.timer = 3
		Global.notifierText = "Canister"
		
	if not audio_stream_player_3d.playing and isGeneratorRunning == true:
			audio_stream_player_3d.play()

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is Player:
		isPlayerIn = true
		temp = true

func _on_area_3d_body_exited(body: Node3D) -> void:
	if body is Player:
		isPlayerIn = false
		temp = false

extends Node3D
var isPlayerIn = false
var temp = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if isPlayerIn and Input.is_action_just_pressed("interact")  and Global.generatorsRunning >= 3 and Global.curItemName == "Master Key":
		Global.escaped = true
	if isPlayerIn and Input.is_action_just_pressed("interact") and not Global.curItemName == "Master Key" and not Global.curItemName == "Canister" and Global.timer <= 0:
		Global.timer = 3
		Global.nofifierShow = true
		temp = false
		Global.notifierText = "Master Key"
	if isPlayerIn and Input.is_action_just_pressed("interact") and Global.generatorsRunning >= 3 and not Global.curItemName == "Canister" and Global.timer <= 0:
		Global.timer = 3
		Global.nofifierShow = true
		temp = false
		Global.notifierText = "All Generators Running"
	
		
		

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is Player:
		isPlayerIn = true
		temp = true

func _on_area_3d_body_exited(body: Node3D) -> void:
	if body is Player:
		isPlayerIn = false
		temp = false

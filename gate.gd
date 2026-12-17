extends Node3D
var isPlayerIn = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if isPlayerIn and Input.is_action_just_pressed("interact")  and Global.generatorsRunning >= 3 and Global.curItemName == "Master Key":
		Global.escaped = true
		
		

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is Player:
		isPlayerIn = true

func _on_area_3d_body_exited(body: Node3D) -> void:
	if body is Player:
		isPlayerIn = false

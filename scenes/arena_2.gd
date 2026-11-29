extends Node2D



@onready var player1 = $Player_1
@onready var player2 = $Player_2
var player1_alive = true
var player2_alive = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass



# this will update the score and say which player has won the battle
func _on_death_area_body_entered(body: Node2D) -> void:
	if body.has_method("player1"):
		player1_alive = false
		print("player1 has died")
		print("player2 has won")
	if body.has_method("player2"):
		player2_alive = false
		print("player2 has died")
		print("player1 has won")
	

	

#this will teleport the player back to the spawn
func _on_death_area_body_exited(body: Node2D) -> void:
	if body.has_method("player1"):
		player1.position = Vector2(470.0,344.0) 
		print("player1 respawned")
	if body.has_method("player2"):
		player2.position = Vector2 (821.0,355.0)
		

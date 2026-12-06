extends Node2D


@onready var pause_screen = $Control/pause_screen
@onready var player1 = $Player_1
@onready var player2 = $Player_2




var player1_alive = true
var player2_alive = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pause_screen.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	pass



# this will update the score and say which player has won the battle
func _on_death_area_body_entered(body: Node2D) -> void:
	if body == player1 or ("is_player2" in body and not body.is_player2):
		player1_alive = false
		Global.p2_score += 1
		if body.has_method("reset_damage"):
			body.reset_damage()
		print("player1 has died")
		print("player2 has won")
		
	elif body == player2 or ("is_player2" in body and body.is_player2):
		player2_alive = false
		Global.p1_score += 1
		if body.has_method("reset_damage"):
			body.reset_damage()
		print("player2 has died")
		print("player1 has won")
		
	

	

#this will teleport the player back to the spawn
func _on_death_area_body_exited(body: Node2D) -> void:
	if body == player1 or ("is_player2" in body and not body.is_player2):
		player1.position = Vector2(-137.0,16.0) 
		body.velocity = Vector2.ZERO
		player1_alive = true
		print("player1 respawned")
		
		print("player1 respawned")
	elif body == player2 or ("is_player2" in body and not body.is_player2):
		player2.position = Vector2 (134.0,16.0)
		body.velocity = Vector2.ZERO
		player2_alive = true
		print("player2 respawned")

func _on_pause_button_pressed() -> void:
	pause_screen.show()
	Global.pause_game = true
	

extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	self.text = str("player 1 score: ", Global.p1_score)

func _on_death_area_body_entered(body: Node2D) -> void:
	if body.has_method("player2"):
		Global.P1_score += 1
		

	

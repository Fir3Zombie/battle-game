extends Label

@export var is_player1_label := true


func _ready() -> void:
	text = "0%"
	if not Global.health_change.is_connected(_on_health_change):
		Global.health_change.connect(_on_health_change)


func _on_health_change(player_is_p2: bool, damage_amount: int) -> void:
	var is_p1_event := not player_is_p2
	if is_p1_event == is_player1_label:
		text = str(damage_amount, "%")

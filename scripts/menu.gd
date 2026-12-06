extends Node2D

@onready var play_button := $play_button



@onready var anim1 = $P1
@onready var anim2 = $P2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if play_button.button_pressed:
		
		Global.next_scene = "map_select"
		Global.transition_scene = true
		
		if Global.transition_scene and Global.next_scene == "map_select":
			Global.finish_changescenes()
			get_tree().change_scene_to_file("res://scenes/map_select.tscn")
		
	anim1.play("movement")
	anim2.play("movement")
		

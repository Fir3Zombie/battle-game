extends Node2D

@onready var con_button = $Construction_button
@onready var island_button = $Island/Island_button
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if con_button.button_pressed:
		
		Global.next_scene = "arena_1"
		Global.transition_scene = true
		
		if Global.transition_scene and Global.next_scene == "arena_1":
			Global.finish_changescenes()
			get_tree().change_scene_to_file("res://scenes/arena_1.tscn")
			
	if island_button.button_pressed:
		
		Global.next_scene = "arena_2"
		Global.transition_scene = true
		
		if Global.transition_scene and Global.next_scene == "arena_2":
			Global.finish_changescenes()
			get_tree().change_scene_to_file("res://scenes/arena_2.tscn")

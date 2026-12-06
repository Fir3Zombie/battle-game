extends CanvasLayer

@onready var pause_screen = $"."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_play_button_pressed() -> void:
	pause_screen.hide()
	Global.pause_game = false
	


func _on_main_menu_button_pressed() -> void:
	Global.next_scene = "menu"
	Global.transition_scene = true
	Global.pause_game = false
	
	if Global.transition_scene and Global.next_scene == "menu":
		Global.finish_changescenes()
		get_tree().change_scene_to_file("res://scenes/menu.tscn")


func _on_map_select_button_pressed() -> void:
	Global.next_scene = "map_select"
	Global.transition_scene = true
	Global.pause_game = false
	
	if Global.transition_scene and Global.next_scene == "map_select":
		Global.finish_changescenes()
		get_tree().change_scene_to_file("res://scenes/map_select.tscn")

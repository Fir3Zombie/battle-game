extends Node


var P2_score := 0
var P1_score := 0

var current_scene := "menu"
var transition_scene := false
var next_scene := ""

func finish_changescenes():
	if next_scene != "":
		current_scene = next_scene
		next_scene = ""
		transition_scene = false

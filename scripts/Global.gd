extends Node

var player1 : CharacterBody2D
var player2 : CharacterBody2D


var p2_score := 0
var p1_score := 0

var pause_game := false

signal health_change

signal death





var current_scene := "menu"
var transition_scene := false
var next_scene := ""

func finish_changescenes():
	if next_scene != "":
		current_scene = next_scene
		next_scene = ""
		transition_scene = false

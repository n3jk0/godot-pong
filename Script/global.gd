extends Node

var player1_score = 0
var player2_score = 0
var last_scored = "Player 1"

func _input(event):
	if event.is_action_pressed("exit"):
		get_tree().quit()

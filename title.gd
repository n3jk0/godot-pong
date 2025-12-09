extends Control

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	$PlayerScoredLabel.text = Global.last_scored + " scored!"
	$CurrentScoreLabel.text = str(Global.player1_score) + " : " + str(Global.player2_score)
	if Input.is_action_just_pressed("continue"):
		get_tree().change_scene_to_file("res://game.tscn")

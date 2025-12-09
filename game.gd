extends Node2D

func _ready() -> void:
	if Global.last_scored == "Player 1":
		$Ball.position = Vector2(250, randi_range(100, 500))
	else:
		$Ball.position = Vector2(900, randi_range(100, 500))
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	$CanvasLayer/Player1ScoreLabel.text = str(Global.player1_score)
	$CanvasLayer/Player2ScoreLabel.text = str(Global.player2_score)

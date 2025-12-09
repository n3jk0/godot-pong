extends CharacterBody2D

var speed: int = 300
var direction: Vector2 = Vector2(1,1)

func _ready() -> void:
	if Global.last_scored == "Player 1":
		direction = Vector2(1, 1)
	else:
		direction = Vector2(-1, -1)

func _physics_process(delta: float) -> void:
	var collision_info: KinematicCollision2D = move_and_collide(direction * speed * delta)
	if collision_info:
		var angle_up: float = round(collision_info.get_angle())
		var angle_down: float = round(collision_info.get_angle(Vector2.DOWN))
		
		if angle_up == 0 || angle_down == 0:
			print("toggle y: ", angle_up, " ", angle_down)
			direction = Vector2(direction.x, -direction.y)
		else:
			print("toggle x: ", angle_up, " ", angle_down)
			direction = Vector2(-direction.x, direction.y)


func _on_end_zone_player_1_body_entered(_body: Node2D) -> void:
	Global.player2_score += 1
	Global.last_scored = "Player 2"
	call_deferred("end_game")


func _on_end_zone_player_2_body_entered(_body: Node2D) -> void:
	Global.player1_score += 1
	Global.last_scored = "Player 1"
	call_deferred("end_game")
	
func end_game():
	get_tree().change_scene_to_file("res://title.tscn")

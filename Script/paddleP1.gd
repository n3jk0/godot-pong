extends CharacterBody2D

const SPEED = 200

func _physics_process(_delta: float) -> void:
	velocity = Vector2(0, Input.get_axis("p1-up", "p1-down")) * SPEED
	
	move_and_slide()

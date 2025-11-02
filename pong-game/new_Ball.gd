extends CharacterBody2D

var start_position: Vector2 
@onready var player_1_score: Label = $"../Player_1 Score"
@onready var player_2_score: Label = $"../Player_2 Score"

@onready var ball: CharacterBody2D = $CharacterBody2D # This line is redundant if the script is on the ball
@onready var viewport_size: Vector2 = get_viewport_rect().size # Get viewport size once
var score1: int = 0
var score2: int = 0

@export var speed: float = 300

func _ready() -> void:
	# Store the current position as the starting position
	start_position = position
	ballmovement()

func _physics_process(_delta: float) -> void:
	var collision = move_and_collide(velocity * _delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())
		$AudioStreamPlayer2D.play()

func ballmovement():
	var extra_offset = 0.0 if randf() < 0.5 else PI
	var angle = extra_offset + randf_range(-PI/3.0, PI/3.0)
	velocity = Vector2(cos(angle), sin(angle)).normalized()
	velocity = velocity * speed

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	# 1. Determine the exit direction and print it
	var exit_direction: String
	# Check the last known x-position of the ball
	if position.x < 0:
		exit_direction = "Left (-x)"
		score1 += 1
		player_1_score.text = "Player 1 Score: " + str(score1)
	elif position.x > viewport_size.x:
		exit_direction = "Right (+x)"
		score1 += 1
		player_1_score.text = "Player 1 Score: " + str(score1)
	elif position.y < 0:
		exit_direction = "Top (-y)"
		score2 += 1
		player_2_score.text = "Player 2 Score: " + str(score2)
	elif position.y > viewport_size.y:
		exit_direction = "Bottom (+y)"
		score2 += 1
		player_2_score.text = "Player 2 Score: " + str(score2)
	else:
		exit_direction = "Undetermined (Ball was likely close to a corner or the edge check failed briefly)"
		#no idea why this happens but here is a fail safe.
		score1 += 1
		score2 += 1
	print("Ball went off screen in direction: ",exit_direction)
	
	await get_tree().create_timer(1.0).timeout
	position = start_position
	ballmovement()

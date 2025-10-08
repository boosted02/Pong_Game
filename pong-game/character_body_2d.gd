extends CharacterBody2D

var Speed: float = 200.0
var score: int=0

@export var Player_id: int
@export var score_UI: Label


func _input(event: InputEvent) -> void:
	if event.is_action_pressed('up-player%d' % Player_id) :
		velocity= Vector2(0, -Speed)
	if event.is_action_pressed('down-player%d' % Player_id) :
		velocity= Vector2(0, Speed)
	if event.is_action_released('up-player%d' % Player_id) or event.is_action_released('down-player%d' % Player_id) :
		velocity= Vector2.ZERO

func _physics_process(_delta: float) -> void:
	move_and_slide()

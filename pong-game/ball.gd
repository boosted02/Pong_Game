extends CharacterBody2D

@export var speed: float = 300
func _ready() -> void:
	ballmovement()

func _physics_process(_delta: float) -> void:
	move_and_slide()

func ballmovement():
	var extra_offset = 0.0 if randf() < 0.5 else PI
	var angle = extra_offset+randf_range(-PI/3.0, PI/3.0)
	velocity=Vector2(cos(angle),sin(angle)).normalized()
	position=get_viewport_rect().size/2.0


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	#update score
	#reint after 1 sec
	await get_tree().create_timer(1.0).timeout
	ballmovement()

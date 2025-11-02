extends CharacterBody2D
@onready var ball: CharacterBody2D = $CharacterBody2D
@onready var viewport_size: Vector2 = get_viewport_rect().size

@export var speed: float = 300
var start_position: Vector2
func _ready() -> void:
	
	ballmovement()

func _physics_process(_delta: float) -> void:
	var collision=move_and_collide(velocity*_delta)
	if collision:
		velocity=velocity.bounce(collision.get_normal())
		$AudioStreamPlayer2D.play()

func ballmovement():
	var extra_offset = 0.0 if randf() < 0.5 else PI
	var angle = extra_offset+randf_range(-PI/3.0, PI/3.0)
	velocity=Vector2(cos(angle),sin(angle)).normalized()
	velocity = velocity * speed
	#position = get_viewport_rect().size / 2


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	await get_tree().create_timer(1.0).timeout
	
	_ready()

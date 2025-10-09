extends CharacterBody2D

var speed: int =300
func _ready() -> void:
	print("Game initiated")
	velocity=Vector2(-200, -200).normalized()*speed
	
	
func _physics_process(delta: float) -> void:
	var collision=move_and_collide(velocity*delta)
	if collision:
		velocity=velocity.bounce(collision.get_normal())

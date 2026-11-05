extends State

var animated_sprite: AnimatedSprite2D

func enter() -> void:
	pass

func physics_update(delta: float) -> void:
	animated_sprite = slime.get_node("AnimatedSprite2D")
	animated_sprite.play("fall")
	slime.velocity.y += slime.gravity * delta
	slime.velocity.x = slime.direction * slime.speed
	slime.move_and_slide()
	if slime.is_on_floor():
		finished.emit("walk")
		return

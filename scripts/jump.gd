extends State

const JUMP_FORCE := -230.0	
var animated_sprite: AnimatedSprite2D

func enter() -> void:
	animated_sprite = slime.get_node("AnimatedSprite2D")
	animated_sprite.play("jump")
	slime.velocity.y = JUMP_FORCE

func physics_update(delta: float) -> void:
	slime.velocity.y += slime.gravity * delta
	slime.velocity.x = slime.direction * slime.speed
	slime.move_and_slide()

	if slime.velocity.y >= 0:
		finished.emit("fall")

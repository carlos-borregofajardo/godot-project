extends State

var jump_timer := 0.0
var ray_cast_right: RayCast2D
var ray_cast_left: RayCast2D
var animated_sprite: AnimatedSprite2D


func enter() -> void:
	ray_cast_right = slime.get_node("RayCastRight")
	ray_cast_left = slime.get_node("RayCastLeft")
	animated_sprite = slime.get_node("AnimatedSprite2D")
	animated_sprite.play("idle")
	jump_timer = randf_range(1.0, 7.0)


func physics_update(delta: float) -> void:
	if not slime.is_on_floor():
		finished.emit("fall")
		return
		
	if ray_cast_right.is_colliding():
		slime.direction = -1
		animated_sprite.flip_h = true
		
	elif ray_cast_left.is_colliding():
		slime.direction = 1
		animated_sprite.flip_h = false
		
	slime.velocity.x = slime.direction * slime.speed
	jump_timer -= delta
	
	if jump_timer <= 0.0 and slime.is_on_floor():
		finished.emit("jump")
		return
		
	slime.move_and_slide()

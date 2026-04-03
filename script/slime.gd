extends Node2D
const speed = 60
var direction = 1

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var ray_cast_right: RayCast2D = $RayCast_right
@onready var ray_cast_left: RayCast2D = $RayCast_left



func _process(delta: float) -> void:
	if ray_cast_left.is_colliding():
		direction = 1
		animated_sprite_2d.flip_h = false
	if ray_cast_right.is_colliding():
		direction = -1
		animated_sprite_2d.flip_h = true
	position.x += direction * speed * delta

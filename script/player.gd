extends CharacterBody2D

const SPEED = 130.0
const JUMP_VELOCITY = -300.0
var Hearts: int = 3
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var other : CharacterBody2D = self
var left = "ui_left"
var right = "ui_right"
var up = "ui_accept"
var path:String

func _ready() -> void:
	path = other.get_path()
	if name.ends_with("2"):
		left = "p2_left"
		right = "p2_right"
		up = "p2_up"
		$AnimatedSprite2D.play("default")
		$AnimatedSprite2D.offset = Vector2(0,0)
	else:
		$AnimatedSprite2D.play("new_animation")

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	if Input.is_action_just_pressed(up) and is_on_floor():
		Jump()
	var direction := Input.get_axis(left, right)
	if direction > 0:
		$AnimatedSprite2D.scale.x *= -1 if $AnimatedSprite2D.scale.x < 0 else 1
	elif direction < 0:
		$AnimatedSprite2D.scale.x *= -1 if $AnimatedSprite2D.scale.x > 0 else 1
	if direction == 0:
		$AnimatedSprite2D.play("default" if name.ends_with("2") else "new_animation")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	move_and_slide()

func Damage():
	Hearts -=1 ;
	if Hearts < 1  :
		if get_node_or_null(path):
			call_deferred("queue_free")
		else:
			Transition.change_scene("res://senecs/main_menu.tscn");#On player Die
	$"../../timeer".HeartsLabel(Hearts,2 if name.ends_with("2") else 1);
	
func Jump(Velo = JUMP_VELOCITY):
	velocity.y = Velo;
	

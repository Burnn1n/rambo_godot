extends CharacterBody2D

var direction_x: float
const SPEED = 300.0
@export var JUMP_VELOCITY = -400.0
@export var GRAVITY = 10

func get_input():
	direction_x = Input.get_axis("left", "right")
	if Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_VELOCITY
		
func apply_gravity():
	velocity.y += GRAVITY

func _physics_process(delta: float) -> void:
	#velocity = direction * speed
	get_input()
	velocity.x = direction_x * SPEED
	apply_gravity()
	move_and_slide()


#
#const SPEED = 300.0
#const JUMP_VELOCITY = -400.0
#
#
#func _physics_process(delta: float) -> void:
	## Add the gravity.
	#if not is_on_floor():
		#velocity += get_gravity() * delta
#
	## Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		#velocity.y = JUMP_VELOCITY
#
	## Get the input direction and handle the movement/deceleration.
	## As good practice, you should replace UI actions with custom gameplay actions.
	#var direction := Input.get_axis("ui_left", "ui_right")
	#if direction:
		#velocity.x = direction * SPEED
	#else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)
#
	#move_and_slide()

extends CharacterBody2D

var direction_x: float
const SPEED = 300.0
@export var JUMP_VELOCITY = 300
@export var GRAVITY = 1000
signal shoot(pos: Vector2, dir: Vector2)
var torso_animation_map = {
	0:  0, #"right",
	45: 7, #"top_right",
	90: 6, #"top",
	135: 5, #"top_left",
	180: 4, #"left",
	225: 3, #"down_left",
	270: 2, #"down",
	315: 1, #"down_right"
}

func get_input():
	direction_x = Input.get_axis("left", "right")
	if Input.is_action_just_pressed("jump"):
		action_jump()
	if Input.is_action_just_pressed("shoot") and $ReloadTimer.time_left == 0:
		print("shoot")
		shoot.emit(position, get_local_mouse_position().normalized())
		$ReloadTimer.start()
		var tween = get_tree().create_tween()
		tween.tween_property($Marker, "scale", Vector2(0.9, 0.9), 0.1)
		tween.tween_property($Marker, "scale", Vector2(0.7, 0.7), 0.1)
		tween.tween_property($Marker, "scale", Vector2(0.5, 0.5), 0.1)
		
func apply_gravity(delta: float):
	velocity.y += GRAVITY * delta

func _physics_process(delta: float) -> void:
	#velocity = direction * speed
	get_input()
	velocity.x = direction_x * SPEED
	apply_gravity(delta)
	move_and_slide()
	animation()
	update_marker()
	
func action_jump():
	if is_on_floor():
		velocity.y = -JUMP_VELOCITY
	
func update_marker():
	$Marker.position = get_local_mouse_position().normalized() * 40

func animation():
	var current_state = 'idle'
	var looking_direction: String
	
		
	var mouse_dir_raw = get_local_mouse_position().normalized()
	var mouse_dir = Vector2((mouse_dir_raw.x), -(mouse_dir_raw.y))
	var deg = rad_to_deg(mouse_dir.angle())
	deg = fmod(deg + 360, 360)
	var snapped := int(round(deg / 45.0) * 45)
	snapped = snapped % 360
	#print(snapped)
	if 0 <= snapped and snapped <= 90 or snapped > 270:
		looking_direction = 'right'
	elif 90 < snapped and snapped < 270:
		looking_direction = 'left'
		
	#run animationd
	#left run
	if direction_x < 0:
		if looking_direction == 'right':
			current_state = "run_backward"
			$Legs.flip_h = false
		else:
			$Legs.flip_h = true
			current_state = "run_forward"
	#right run
	elif direction_x > 0:
		if looking_direction == "left":
			current_state = "run_backward"
			$Legs.flip_h = true
		else:
			current_state = "run_forward"
			$Legs.flip_h = false
			#$Torso.flip_h = false
	$Torso.frame = torso_animation_map[snapped]
	
	#jump animation
	if not is_on_floor():
		current_state = "jump"
	$AnimationPlayer.current_animation = current_state
	
	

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

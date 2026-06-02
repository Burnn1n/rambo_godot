extends CharacterBody2D

var direction: Vector2
var speed := 50
var player: CharacterBody2D
var hp := 3
	
func _on_detection_area_body_entered(player_body: Node2D) -> void:
	player = player_body
	print('drone activated')
	pass # Replace with function body.

func _physics_process(_delta: float) -> void:
	if player:
		var dir = (player.position - position).normalized()
		velocity = dir * speed
		move_and_slide()

# player leave drone vision area
func _on_detection_area_body_exited(_player_body: Node2D) -> void:
	player = null

func hit():
	hp -= 1
	if hp <= 0:
		explode()
	
# Drone hits player
func _on_collision_area_body_entered(_body: Node2D) -> void:
	explode()
		
func explode():
	$AudioStreamPlayer2D.play()
	speed = 0
	$AnimatedSprite2D.hide()
	$ExplosionSprite.show()
	$AnimationPlayer.play("explode")
	await $AnimationPlayer .animation_finished
	chain_reaction()
	
	queue_free()  
func chain_reaction():
	print('chain_reaction worked')
	for drone in get_tree().get_nodes_in_group("Drones"):
		print(position.distance_to(drone.position))
		if position.distance_to(drone.position) < 15:
			drone.explode()

extends Area2D

var direction: Vector2
var BULLET_SPEED := 600

func setup(pos: Vector2, dir: Vector2):
	position = pos + dir * 12
	direction = dir

func _physics_process(delta: float) -> void:
	position += direction * BULLET_SPEED * delta

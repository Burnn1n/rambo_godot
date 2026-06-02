extends Area2D

var direction: Vector2
var BULLET_SPEED := 400

func _ready() -> void:
	$Sprite2D.scale = Vector2.ZERO
	var tween = get_tree().create_tween()
	tween.tween_property($Sprite2D, "scale", Vector2.ONE, 0.5).from(Vector2.ZERO)
	#shoot sound
	$AudioStreamPlayer2D.play() 

func setup(pos: Vector2, dir: Vector2):
	position = pos + dir * 12
	direction = dir

func _physics_process(delta: float) -> void:
	position += direction * BULLET_SPEED * delta

# bullet hits drone
func _on_body_entered(body: Node2D) -> void:
	if "hit" in body:
		body.hit()
	queue_free()

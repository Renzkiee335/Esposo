extends Area2D

signal hit

@export var speed: int = 400
@export var player_frames: SpriteFrames

var screen_size: Vector2
var _direction: float = 1.0

func _ready() -> void:
	screen_size = get_viewport_rect().size
	
	if $AnimatedSprite2D and player_frames:
		$AnimatedSprite2D.sprite_frames = player_frames
		$AnimatedSprite2D.play("idle") # start idle
	
	hide()


func _process(delta: float) -> void:
	var velocity: Vector2 = Vector2.ZERO

	if Input.is_action_pressed("move_right"):
		velocity.x += 1
		_direction = 1.0
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
		_direction = -1.0
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1

	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		position += velocity * delta

		# 🔥 Animation control
		if abs(velocity.x) > 0:
			$AnimatedSprite2D.play("walk")
		elif velocity.y < 0:
			$AnimatedSprite2D.play("up")
	else:
		$AnimatedSprite2D.play("idle") # better than stop

	# Clamp position inside screen
	position.x = clamp(position.x, 30, screen_size.x - 30)
	position.y = clamp(position.y, 30, screen_size.y - 30)

	# Flip left/right
	$AnimatedSprite2D.flip_h = _direction < 0


func start(pos: Vector2) -> void:
	position = pos
	show()
	$CollisionShape2D.disabled = false


func _on_body_entered(_body: Node2D) -> void:
	hide()
	hit.emit()
	$CollisionShape2D.set_deferred("disabled", true)

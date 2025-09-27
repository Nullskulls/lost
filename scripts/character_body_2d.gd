extends CharacterBody2D

const SPEED := 200
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
var attacking := false

func _ready() -> void:
	if sprite:
		sprite.animation_finished.connect(_on_anim_finished)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		_attack()

func _attack() -> void:
	if not sprite: return
	if sprite.sprite_frames and sprite.sprite_frames.has_animation("attack"):
		attacking = true
		sprite.play("attack")

func _on_anim_finished() -> void:
	if sprite.animation == "attack":
		attacking = false

func _physics_process(delta: float) -> void:
	var x := 0
	var y := 0

	if Input.is_key_pressed(KEY_A): x -= 1
	if Input.is_key_pressed(KEY_D): x += 1
	if Input.is_key_pressed(KEY_W): y -= 1  # up is negative Y
	if Input.is_key_pressed(KEY_S): y += 1

	var moving := (x != 0 or y != 0)

	# prevent faster diagonals
	var scale := 1.0
	if x != 0 and y != 0:
		scale = 0.70710678

	velocity.x = x * SPEED * scale
	velocity.y = y * SPEED * scale

	if x != 0 and sprite:
		sprite.flip_h = x < 0

	if sprite:
		if attacking:
			pass
		elif moving:
			if sprite.animation != "walking" or not sprite.is_playing():
				if sprite.sprite_frames and sprite.sprite_frames.has_animation("walking"):
					sprite.play("walking")
		else:
			if sprite.animation != "attack" and sprite.is_playing():
				sprite.stop()

	move_and_slide()

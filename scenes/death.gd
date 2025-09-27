extends Area2D

signal player_killed
@export var reload_delay := 0.1  # small delay so queue_free/death anims can settle

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	if not (body.is_in_group("player") or body is CharacterBody2D):
		return

	# Prevent multiple triggers while we handle death/reload
	set_deferred("monitoring", false)

	await _kill_player(body)
	emit_signal("player_killed")

	# optional tiny wait so frees/animations register cleanly
	await get_tree().create_timer(reload_delay).timeout
	get_tree().reload_current_scene()

func _kill_player(body: Node) -> void:
	if body.has_method("die"):
		# If your player emits a `died` signal at the end of die(), prefer waiting for it:
		if body.has_signal("died"):
			body.die()
			await body.died
		else:
			body.die()
			# Fallback: give it a frame to run any internal logic
			await get_tree().process_frame
	else:
		body.queue_free()
		await body.tree_exited

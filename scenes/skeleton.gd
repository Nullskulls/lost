extends Area2D
var attempts = 3
var kills = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _input(event):

	if event.is_action_pressed("MOUSE_BUTTON_LEFT"):
		print("clicked")
		if get_overlapping_bodies().size() == 1:
			if attempts <= 0:
				print("deadwwwaw")
				queue_free()
			else:
				attempts -= 1
				kills += 1
				print("hit not dead")

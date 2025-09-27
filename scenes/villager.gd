extends Area2D
@onready var label: Label = $"../../Label"
		

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _input(event):
	if event.is_action_pressed("ekey"):
		if get_overlapping_bodies().size() == 1:
			while label.visible_ratio != 1:
				label.visible_ratio += 0.05
				await get_tree().create_timer(.1).timeout

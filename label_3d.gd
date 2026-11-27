extends Label3D


func _ready():
	var label = Label3D.new()

	label.text = "Objective"
	label.position = Vector3(0, 1.5, 0)
	label.pixel_size = 0.01
	label.modulate = Color.YELLOW

	add_child(label)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	

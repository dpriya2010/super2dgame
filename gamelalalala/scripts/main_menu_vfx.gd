extends Node3D

@onready var camera_pivot = $camera_pivot
var rotation_speed = 8
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	camera_pivot.rotation_degrees.y += delta * rotation_speed

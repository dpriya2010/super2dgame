extends Node3D

var SENSITIVITY = 0.006

var min_limiting_x: float = -0.8
var max_limiting_x: float = 0.3

var horizontal_velocity: float = 2.0
var vertical_velocity: float = 1.0

func _process(delta: float) -> void:
	var joy_dir = Input.get_vector("look_left", "look_right", "look_up", "look_down")
	rotate_from_vector(joy_dir * delta * Vector2(horizontal_velocity, vertical_velocity))
	
func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotate_from_vector(event.relative * SENSITIVITY)


func rotate_from_vector(v: Vector2):
	if v.length() == 0: return
	rotation.y -= v.x
	rotation.x -= v.y
	rotation.x = clamp(rotation.x, min_limiting_x, max_limiting_x)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

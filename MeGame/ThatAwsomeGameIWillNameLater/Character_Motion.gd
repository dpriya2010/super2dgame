extends CharacterBody3D

@export_category("PlayerPhysicsSetting")
var CURRENT_SPEED
@export var WALK_SPEED = 5.0
@export var RUNNING_SPEED = 9.5
@export var JUMP_VELOCITY = 5
@export var SENSITIVITY = 0.02

# Bobbing settings
@export var BOB_FREQUENCY = 2.0
@export var BOB_AMPLITUDE = 0.08

# FOV settings
@export var NORMAL_FOV = 75.0
@export var CHANGE_OF_FOV = 1.5

# Gravity
@export var GRAVITY = 10

# Internal variables
var TIME_BOB = 0.0

@onready var Head = $Head
@onready var Camera = $Head/Camera3D
@onready var BobbingShader = preload("res://MAIN.gdshader")

const MIN_CAMERA_ROT_X = deg_to_rad(-65)
const MAX_CAMERA_ROT_X = deg_to_rad(89)

func _ready():
	Camera.material_override = BobbingShader

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		var rel_x = -event.relative.x * SENSITIVITY
		var rel_y = -event.relative.y * SENSITIVITY
		Head.rotate_y(rel_x)
		Camera.rotate_x(rel_y)
		Camera.rotation.x = clamp(Camera.rotation.x, MIN_CAMERA_ROT_X, MAX_CAMERA_ROT_X)

func _physics_process(delta):
	var on_floor = is_on_floor()
	var run_pressed = Input.is_action_pressed("Run")
	var jump_pressed = Input.is_action_just_pressed("Jump")
	var escape_pressed = Input.is_action_pressed("Escape")

	if not on_floor:
		velocity.y -= GRAVITY * delta

	if jump_pressed and on_floor:
		velocity.y = JUMP_VELOCITY

	CURRENT_SPEED = RUNNING_SPEED if run_pressed else WALK_SPEED

	var input_dir = Input.get_vector("Left", "Right", "Up", "Down")
	var direction = (Head.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	if on_floor:
		if direction:
			velocity.x = direction.x * CURRENT_SPEED
			velocity.z = direction.z * CURRENT_SPEED
		else:
			velocity.x = lerp(velocity.x, 0.0, delta * 6.0)
			velocity.z = lerp(velocity.z, 0.0, delta * 6.0)
	else:
		velocity.x = lerp(velocity.x, direction.x * CURRENT_SPEED, delta * 2.5)
		velocity.z = lerp(velocity.z, direction.z * CURRENT_SPEED, delta * 2.5)

	TIME_BOB += delta * velocity.length() * float(on_floor)
	Camera.material_override.set_shader_param("time_bob", TIME_BOB)

	var velocity_clamped = clamp(velocity.length(), 0.5, RUNNING_SPEED * 2)
	var target_fov = NORMAL_FOV + CHANGE_OF_FOV * velocity_clamped
	Camera.fov = lerp(Camera.fov, target_fov, delta * 9.0)

	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED if not escape_pressed else Input.MOUSE_MODE_VISIBLE)

	move_and_slide()

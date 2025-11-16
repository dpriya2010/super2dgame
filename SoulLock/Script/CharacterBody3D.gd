extends CharacterBody3D


var jump_height: float = 2.25
var jump_peak_time: float = 0.4
var jump_descent_time: float = 0.3


@onready var jump_velocity: float = ((2.0 * jump_height) / jump_peak_time) * -1.0
@onready var jump_gravity: float = ((-2.0 * jump_height) / (jump_peak_time * jump_peak_time)) * -1.3
@onready var fall_gravity: float = ((-2.0 * jump_height) / (jump_peak_time * jump_descent_time)) * -1.0
@onready var camera: SpringArm3D = $CameraController
@onready var godette_animation: AnimationPlayer = $godette/AnimationPlayer
@onready var godette: Node3D = $godette


var BaseSpeed: float = 5.0
var SprintSpeed: float = 10.0
var MaxBaseSpeed: float = 5.0
var MaxSprintSpeed: float = 10.0
var MovementInput = Vector2.ZERO
var defend := false:
	set(value):
		if not defend and value:
			godette.defend(true)
		if defend and not value:
			godette.defend(false)
		defend = value


func _physics_process(delta: float) -> void:
	#velocity = Vector3(MovementInput.x, 0, MovementInput.y) * BaseSpeed
	move(delta)
	jump(delta)
	abilitys()
	move_and_slide()

func move(delta) -> void:
	MovementInput = Input.get_vector("a","d","w","s").rotated(-camera.global_rotation.y)
	var Velocity_2D = Vector2(velocity.x, velocity.z)
	var is_sprinting: bool = Input.is_action_pressed("shift")

	if MovementInput != Vector2.ZERO:
		var Speed = SprintSpeed if is_sprinting else BaseSpeed
		
		Velocity_2D = (MovementInput * BaseSpeed * delta) * 100
		Velocity_2D = Velocity_2D.limit_length(Speed)
		velocity.x = Velocity_2D.x
		velocity.z = Velocity_2D.y
		godette.SetMoveState("Running_B")
		var target_angle = -MovementInput.angle() + 1.57079633
		godette.rotation.y = rotate_toward(godette.rotation.y, target_angle, 8.0 * delta)
		
	else:
		Velocity_2D = Velocity_2D.move_toward(Vector2.ZERO, BaseSpeed * 5.0 * delta)
		velocity.x = Velocity_2D.x
		velocity.z = Velocity_2D.y
		godette.SetMoveState("Idle")

	
func jump(delta) -> void:
	if is_on_floor():
		if Input.is_action_just_pressed("jump"):
			velocity.y -= jump_velocity
			
	else:
		godette.SetMoveState("In_Air")
		var gravity = jump_gravity if velocity.y > 0.0 else fall_gravity
		velocity.y -= gravity * delta

func abilitys() -> void:
	if Input.is_action_just_pressed("Attack"):
		godette.attack()
	defend = Input.is_action_pressed("Block")

extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 10

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = 20
var sensitivity = 0.008
var selected_block = 0

@onready var camera_3d = $Camera3D
@onready var ray_cast_3d = $Camera3D/RayCast3D
@onready var hotbar = $Hotbar

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	hotbar.select(0)

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		rotation.y = rotation.y - event.relative.x * sensitivity
		camera_3d.rotation.x = camera_3d.rotation.x - event.relative.y * sensitivity
		camera_3d.rotation.x = clamp(camera_3d.rotation.x, deg_to_rad(-100), deg_to_rad(100))
		

func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity.y -= gravity * delta

	# Handle jump.
	if Input.is_action_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir = Input.get_vector("Left", "Right", "Forward", "Back")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
		
	if Input.is_action_just_pressed("break"):
		if ray_cast_3d.is_colliding():
			if ray_cast_3d.get_collider().has_method("destroy_block"):
				ray_cast_3d.get_collider().destroy_block(ray_cast_3d.get_collision_point() - ray_cast_3d.get_collision_normal())

	if Input.is_action_just_released("func"):
		if ray_cast_3d.is_colliding():
			if ray_cast_3d.get_collider().has_method("place_block"):
				ray_cast_3d.get_collider().place_block(ray_cast_3d.get_collision_point() + ray_cast_3d.get_collision_normal(), selected_block)
		
	if Input.is_action_just_pressed("key1"):
		selected_block = 0
		hotbar.select(0)
	if Input.is_action_just_pressed("key2"):
		selected_block = 1
		hotbar.select(1)
	if Input.is_action_just_pressed("key3"):
		selected_block = 2
		hotbar.select(2)
	if Input.is_action_just_pressed("key4"):
		selected_block  = 3
		hotbar.select(3)
	if Input.is_action_just_pressed("key5"):
		selected_block = 4
		hotbar.select(4)
	if Input.is_action_just_pressed("key6"):
		selected_block = 5
		hotbar.select(5)
	if Input.is_action_just_pressed("key7"):
		selected_block = 6
		hotbar.select(6)
	if Input.is_action_just_pressed("key8"):
		selected_block = 7
		hotbar.select(7)
	if Input.is_action_just_pressed("key9"):
		selected_block = 8
		hotbar.select(8)
	if Input.is_action_just_pressed("key0"):
		selected_block = 9
		hotbar.select(9)
	if Input.is_action_pressed("zoom"):
		camera_3d.set_fov(30)
	if not Input.is_action_pressed("zoom"):
		camera_3d.set_fov(75)

	
	move_and_slide()

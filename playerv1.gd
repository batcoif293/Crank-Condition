#player.gd script. pre crouch system

extends CharacterBody3D

# --- Settings ---
const SPEED        = 3.5
const SPRINT_SPEED = 6.3
const JUMP_VELOCITY = 3.5
const MOUSE_SENS   = 0.002
const CROUCH_SPEED = 1.7
const CROUCH_HEIGHT = 0.9      # CollisionShape height while crouching
const STAND_HEIGHT = 1.8       # normal CapsuleShape height
const CROUCH_HEAD_Y = 0.1      # head position while crouching
const STAND_HEAD_Y = 0.6       # normal head Y position
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

# --- Node refs ---
@onready var head: Node3D = $Head          # must match exactly
@onready var camera: Camera3D = $Head/Camera3D  # must match exactly

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _unhandled_input(event: InputEvent) -> void:
	# Mouse look
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * MOUSE_SENS)          # left/right on body
		head.rotate_x(-event.relative.y * MOUSE_SENS)     # up/down on head
		head.rotation.x = clamp(head.rotation.x, -PI/2, PI/2)

	# Release mouse with Escape
	if event.is_action_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func _physics_process(delta: float) -> void:
	# Gravity
	if not is_on_floor():
		velocity.y -= gravity * delta

	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# WASD movement (relative to where the player is facing)
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	var speed := SPRINT_SPEED if Input.is_action_pressed("sprint") else SPEED

	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	move_and_slide()

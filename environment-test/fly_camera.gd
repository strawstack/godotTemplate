extends Node3D

var mouse_sens = 0.3

var walkSpeed = 3
var runSpeed = 6
var speed = walkSpeed

# Maximum look angles
const MAX_LOOK_UP = 90.0
const MAX_LOOK_DOWN = -90.0

func _ready():
	pass

func _input(event):

	# https://forum.godotengine.org/t/how-to-make-the-camera-moves-by-the-mouse-in-3d/24201/2
	if event is InputEventMouseMotion:
		# Rotate player left/right
		$Node3D.rotate_y(deg_to_rad(-event.relative.x * mouse_sens))

		# Calculate new camera pitch
		var camera = $Node3D/Camera3D
		var new_pitch = camera.rotation_degrees.x - event.relative.y * mouse_sens

		# Clamp pitch
		new_pitch = clamp(new_pitch, MAX_LOOK_DOWN, MAX_LOOK_UP)

		camera.rotation_degrees.x = new_pitch

# Called on every physics frame
func _physics_process(delta):

	# Set player direction to Zero 
	var direction = Vector3.ZERO

	# Obtain forward and right directions based on rotation of Camera Pivot
	var forward = -1 * $Node3D/Camera3D.get_global_transform().basis.z
	var right = $Node3D.get_global_transform().basis.x

	# Increase speed when shift is held
	if Input.is_action_pressed("shift_key"):
		speed = runSpeed
	else:
		speed = walkSpeed

	# Add up current player direction based on input 
	if Input.is_action_pressed("right"):
		direction += right

	if Input.is_action_pressed("left"):
		direction += -1 * right

	if Input.is_action_pressed("back"):
		direction += -1 * forward

	if Input.is_action_pressed("forward"):
		direction += forward

	var dir = direction.normalized()
	position += dir * speed * delta

extends Node3D

@export var focusObject: Node3D

var mouse_sens = 0.3

var zoomSpeed = 1
var walkSpeed = 3
var runSpeed = 6
var speed = walkSpeed

# Maximum look angles
const MAX_LOOK_UP = 90.0
const MAX_LOOK_DOWN = -90.0

var camera: Camera3D

func _ready() -> void:
	camera = $Node3D/Node3D/Camera3D
	if focusObject:
		position = focusObject.get_position() 

func _input(event):
	# https://forum.godotengine.org/t/how-to-make-the-camera-moves-by-the-mouse-in-3d/24201/2
	if event is InputEventMouseMotion:
		# Rotate player left/right
		$Node3D.rotate_y(deg_to_rad(-event.relative.x * mouse_sens))

		# Calculate new camera pitch
		var pivotX = $Node3D/Node3D
		var new_pitch = pivotX.rotation_degrees.x - event.relative.y * mouse_sens

		# Clamp pitch
		new_pitch = clamp(new_pitch, MAX_LOOK_DOWN, MAX_LOOK_UP)

		pivotX.rotation_degrees.x = new_pitch

func _process(_delta: float) -> void:
	var distance = camera.get_position().z
	if Input.is_action_just_pressed("scroll_up"):
		distance -= zoomSpeed
	if Input.is_action_just_pressed("scroll_down"):
		distance += zoomSpeed
	camera.position.z = clamp(distance, 1, 20)

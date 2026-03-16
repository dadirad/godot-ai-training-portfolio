extends CharacterBody3D

@export var speed: float = 5.0
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta

	var dir = Vector3.ZERO

	if Input.is_key_pressed(KEY_W):
		dir.z -= 1
		print("W pressed")
	if Input.is_key_pressed(KEY_S):
		dir.z += 1
	if Input.is_key_pressed(KEY_A):
		dir.x -= 1
	if Input.is_key_pressed(KEY_D):
		dir.x += 1

	velocity.x = dir.x * speed
	velocity.z = dir.z * speed
	move_and_slide()

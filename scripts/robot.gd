extends RigidBody3D

func _physics_process(delta: float) -> void:
	var forward = Input.get_axis(&"drive_backward", &"drive_forward");
	var lateral = Input.get_axis(&"drive_right", &"drive_left");
	var turn = Input.get_axis(&"rotate_clockwise", &"rotate_counterclockwise")
	
	apply_central_force(Vector3(lateral, 0, forward).normalized().rotated(Vector3.UP, rotation.y) * 15)
	apply_torque(Vector3(0, turn * 15, 0))

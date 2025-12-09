extends RigidBody3D

var forceScale = 10;

func _physics_process(delta: float) -> void:
	var forward = Input.get_axis(&"drive_backward", &"drive_forward") * forceScale;
	var lateral = Input.get_axis(&"drive_right", &"drive_left") * forceScale;
	
	apply_force(Vector3(lateral, 0, forward), Vector3(0, -0.224, 0))

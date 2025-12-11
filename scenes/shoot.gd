extends Node3D
const Ball = preload("res://scenes/Ball.tscn")

func _input(event: InputEvent):
	if event.is_action_pressed(&"shoot"):
		print("shoot")
		var new_ball := Ball.instantiate()
		(new_ball as RigidBody3D).linear_velocity = Vector3(0, 5, 0)
		add_child(new_ball)

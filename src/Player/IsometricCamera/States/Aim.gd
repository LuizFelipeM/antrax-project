extends CameraState
# Activates the aiming mode for the camera.
# Moves the camera to the character's shoulder, and narrows the field of view.
# Projects a target on the environment.


onready var tween: = $Tween

export var fov: = 40.0
export var offset_camera: = Vector3(0.75, -0.7, 0)


func unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_aim"):
		_state_machine.transition_to("Camera/Default")

	elif event.is_action_pressed("fire"):
		_state_machine.transition_to("Camera/Default")
		var target_position: Vector3 = (
			isometric_camera.aim_ray.get_collision_point()
			if isometric_camera.aim_ray.is_colliding()
			else isometric_camera.get_global_transform().origin
		)
		isometric_camera.emit_signal("aim_fired", target_position)

	else:
		_parent.unhandled_input(event)


func process(delta: float) -> void:
	_parent.process(delta)
	isometric_camera.aim_target.update(isometric_camera.aim_ray)


func enter(msg: Dictionary = {}) -> void:
	_parent._is_aiming = true
	isometric_camera.aim_target.visible = true

	isometric_camera.spring_arm.translation = isometric_camera._position_start + offset_camera

	tween.interpolate_property(isometric_camera.camera, 'fov', isometric_camera.camera.fov, fov, 0.5, Tween.TRANS_QUAD, Tween.EASE_OUT)
	tween.start()


func exit() -> void:
	_parent._is_aiming = false
	isometric_camera.aim_target.visible = false

	isometric_camera.spring_arm.translation = isometric_camera.spring_arm._position_start

	tween.interpolate_property(isometric_camera.camera, 'fov', isometric_camera.camera.fov, _parent.fov_default, 0.5, Tween.TRANS_QUAD, Tween.EASE_OUT)
	tween.start()

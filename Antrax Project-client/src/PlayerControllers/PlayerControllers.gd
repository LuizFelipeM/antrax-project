extends EntityBody
class_name PlayerControllers


onready var camera: IsometricCamera = $IsometricCamera
#onready var state_machine: StateMachine = $StateMachine
onready var move: = $StateMachine/Move
onready var skill_manager: SkillManager = $SkillManager

var _visible_entities: = []


func _ready() -> void:
#	._ready()
	if not visible:
		show()


func _physics_process(delta: float) -> void:
	_toggle_entities_visibility()


func _toggle_entities_visibility() -> void:
	for entity in _visible_entities:
		var space_state: = get_world().get_direct_space_state()
		var ray_intersection: = space_state.intersect_ray(
			self.global_transform.origin,
			entity.global_transform.origin,
			[self],
			_collision_mask
		)
		if (
			ray_intersection and
			ray_intersection.collider is KinematicBody and
			ray_intersection.collider == entity
		):
			_visiblity(entity, true)
		if (
			ray_intersection and
			not ray_intersection.collider is KinematicBody and
			not ray_intersection.collider == entity
		):
			_visiblity(entity, false)


func _visiblity(body: KinematicBody, is_visible: bool) -> void:
	if body.visible and not is_visible:
		body.hide()
	if not body.visible and is_visible:
		body.show()


func _on_VisibilityRange_body_entered(body: Node) -> void:
	if body is KinematicBody and body != self:
		_visible_entities.push_back(body)


func _on_VisibilityRange_body_exited(body: Node) -> void:
	if body is KinematicBody and body != self:
		_visible_entities.erase(body)
		_visiblity(body, false)


func _on_SkillManager_cast_canceled() -> void:
	move.slow = 0
	# XISTO Fix this call
	_status.cast_canceled()
	skill_manager.on_cast_canceled()


func _on_cast_started(cast_timer: Timer, slow: float) -> void:
	_status.change_cast(cast_timer)
	move.slow = slow
	# XISTO Fix this call
	skill_manager.on_cast_started()


func _on_cast_ended() -> void:
	move.slow = 0
	# XISTO Fix this call
	skill_manager.on_cast_ended()


func interrupt() -> void:
	move.slow = 1
	skill_manager.interrupt()


func resume() -> void:
	move.slow = 0
	skill_manager.resume()

extends EntityBody
class_name PlayerControllers


onready var camera: IsometricCamera = $IsometricCamera
onready var state_machine: StateMachine = $StateMachine

var _visible_entities: = []

var shot: = preload("res://generics/Skills/Shot/Shot.tscn")
var aoe: = preload("res://generics/Skills/AoE/AoE.tscn")

var can_shoot: = true
var can_punch: = true


func ready() -> void:
	if not visible:
		show()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("lmb") and can_shoot:
		can_shoot = false
		var instance: BaseSkill = shot.instance()
		add_child(instance)
		instance.connect("cooldown_timeout", self, "_on_shot_timeout")
		instance.execute(self)
	
	if event.is_action_pressed("rmb") and can_punch:
		can_punch = false
		var instance: = aoe.instance()
		add_child(instance)
		instance.connect("cooldown_timeout", self, "_on_punch_timeout")
		instance.execute(self)


func _physics_process(delta: float) -> void:
	_toggle_entities_visibility()


func _on_shot_timeout() -> void:
	can_shoot = true


func _on_punch_timeout() -> void:
	can_punch = true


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

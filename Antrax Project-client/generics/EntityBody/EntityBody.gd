extends KinematicBody
class_name EntityBody


export var visibility_range_path: NodePath
export var status_path: NodePath
export var skin_path: NodePath

onready var _visibility_range: Area = get_node(visibility_range_path) if visibility_range_path else null
onready var _status: Status = get_node(status_path)
onready var _skin: PlayerSkin = get_node(skin_path)

var _visible_entities: = []
var _collision_mask: int


func _ready() -> void:
	hide()
	_collision_mask = _get_collision_mask()
	_status.connect("health_depleated", self, "_on_health_depleated")
	if _visibility_range != null:
		_visibility_range.connect("body_entered", self, "_on_visibylity_range_body_entered")
		_visibility_range.connect("body_exited", self, "_on_visibylity_range_body_exited")
	ready()


func ready() -> void:
	pass


func _physics_process(delta: float) -> void:
	_toggle_entities_visibility()
	physics_process(delta)


func physics_process(delta: float) -> void:
	pass


func _get_collision_mask() -> int:
	var collision_mask: int = 0
	for i in range(0, 31):
		collision_mask += pow(2, i) if get_collision_mask_bit(i) else 0
	return collision_mask


func handle_hit(value: float) -> void:
	_handle_health_change(value)


func handle_energy(value: float) -> void:
	_handle_energy_change(value)


func _on_health_depleated() -> void:
	queue_free()


func _handle_health_change(value: float) -> void:
	_status.change_health(value)


func _handle_energy_change(value: float) -> void:
	_status.change_energy(value)


func _on_visibylity_range_body_entered(body: Node) -> void:
	if body is KinematicBody and body != self:
		_visible_entities.push_back(body)


func _on_visibylity_range_body_exited(body: Node) -> void:
	if body is KinematicBody and body != self:
		_visible_entities.erase(body)
		_visiblity(body, false)


func _toggle_entities_visibility() -> void:
	for entity in _visible_entities:
		var space_state: = get_world().get_direct_space_state()
		var ray_intersection: = space_state.intersect_ray(
			self.global_transform.origin,
			entity.global_transform.origin,
			[self],
			_collision_mask
		)
		if ray_intersection and ray_intersection.collider is KinematicBody:
			_visiblity(entity, true)
		if ray_intersection and not ray_intersection.collider is KinematicBody:
			_visiblity(entity, false)


func _visiblity(body: KinematicBody, is_visible: bool) -> void:
	if body.visible and not is_visible:
		body.hide()
	if not body.visible and is_visible:
		body.show()

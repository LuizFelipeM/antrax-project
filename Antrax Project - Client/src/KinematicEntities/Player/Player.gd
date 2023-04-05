extends KinematicEntity
class_name Player


onready var camera: IsometricCamera = $IsometricCamera
onready var player_name: = $Name
onready var inventory: = $Inventory

var _visible_entities: = []


func _ready() -> void:
	_set_player_name()
	_set_camera()
	_set_layer()
	
	if not visible:
		show()


func _physics_process(delta: float) -> void:
	_toggle_entities_visibility()


func _set_player_name() -> void:
	player_name.text = GameState.players[int(name)].name


func _set_camera() -> void:
	camera.camera.current = true
	Mouse.load_camera_and_viewport()


func _set_layer() -> void:
	var team = Teams.PROPS.TEAM_1 if is_in_group(Teams.PROPS.TEAM_1.name) else Teams.PROPS.TEAM_2
	set_collision_layer_bit(team.collision_layer, true)


func _toggle_entities_visibility() -> void:
	for entity in _visible_entities:
		var space_state: = get_world().get_direct_space_state()
		var ray_intersection: = space_state.intersect_ray(
			global_transform.origin,
			entity.global_transform.origin,
			[self],
			8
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

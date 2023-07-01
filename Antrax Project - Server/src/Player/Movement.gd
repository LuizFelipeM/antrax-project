extends Node


onready var player: Player = owner

var gravity: = -100.0
var velocity: = Vector3.ZERO
var _forced_movement: FuncRef = null


remote func update(states: Dictionary) -> void:
	player.input_object_states.states = states


func _physics_process(delta: float) -> void:
	if _forced_movement != null and not _forced_movement.is_valid():
		set_forced_movement(null)
	
	if not player.is_stuned:
		if _forced_movement != null:
			velocity = player.move_and_slide(_forced_movement.call_func(delta), Vector3.UP)
		else:
			if player.input_object_states.states.has("M"):
				velocity = calculate_velocity(delta, velocity, player.input_object_states.states.M)
				velocity = player.move_and_slide(velocity, Vector3.UP)
	
	if player.input_object_states.states.has("R"):
		player.global_transform.basis = Basis(player.input_object_states.states.R)
	
	player.object_states.states = {
		M = player.global_transform.origin,
		R = player.global_transform.basis.get_rotation_quat()
	}


func calculate_velocity(delta: float, current_velocity: Vector3, move_direction: Vector3) -> Vector3:
#	var new_velocity: = current_velocity
	var items_move_speed: = 0
	for item in player.inventory.items:
		items_move_speed += item.move_speed
	
	var new_velocity: Vector3 = move_direction * (player.stats.move_speed + items_move_speed)
	new_velocity.y = current_velocity.y + gravity * delta

	return new_velocity


func set_forced_movement(forced_movement: FuncRef) -> void:
	_forced_movement = forced_movement

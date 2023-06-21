extends Spatial

export(float, 0, 100) var height
export(float, 0, 100) var time_to_peak
export(float, 0, 100) var time_to_descent

onready var duration: = Skills.get_skill("Jump").duration
onready var jump_velocity: float = (2.0 * height) / time_to_peak
onready var jump_gravity: float = ((-2.0 * height) / (time_to_peak * time_to_peak)) * -1.0
onready var fall_gravity: float = ((-2.0 * height) / (time_to_descent * time_to_descent)) * -1.0

var direction: Vector3
var target: Vector3
var caster: Player
var velocity: = Vector3.ZERO
var total_distance: = 0.0
var a: = 0.0
var _range: = 0.0


func execute(dto: ExecuteSkillDto) -> void:
	name = dto.skill_name
	caster = dto.caster
	target = dto.mouse_coordinates
	direction = -caster.global_transform.basis.z
	total_distance = caster.global_transform.origin.distance_to(target)
	var xmax: = total_distance / 2
	a = height / (xmax * (xmax - total_distance))
	_range = total_distance / duration
	print("range = ", _range, " direction = ", direction, " total_distance = ", total_distance, " xmax = ", xmax, " a = ", a)
	caster.movement.set_forced_movement(funcref(self, "calculate_jump"))


func calculate_jump(delta: float) -> Vector3:
	velocity = direction * _range
	velocity.y += get_gravity() * delta
	return velocity


func get_gravity() -> float:
	var distance: = caster.global_transform.origin.distance_to(target)
	var x: = total_distance - distance
	var y: = a * x * (x - total_distance)
	print(a, " * ", x, " * (", x, " - ", total_distance, ") = ", y)
	return y
#	if distance > half_distance:
#		return jump_gravity
#	else:
#		return fall_gravity


func _on_DurationTimer_timeout() -> void:
	remove()


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)

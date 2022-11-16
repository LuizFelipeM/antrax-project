extends KinematicBody
class_name EntityBody


export var status_path: NodePath
export var skin_path: NodePath

onready var _status: Status = get_node(status_path)
onready var _skin: PlayerSkin = get_node(skin_path)
onready var _collision_mask: = _get_collision_mask()

var skill_enablers: Dictionary = {
	lmb = false,
	rmb = false,
	q = false,
	e = false,
	r = false,
	f = false, # Deploy the bomb 
	space = false
}


func _ready() -> void:
	hide()
	_status.connect("health_depleated", self, "_on_health_depleated")
	ready()


func ready() -> void:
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

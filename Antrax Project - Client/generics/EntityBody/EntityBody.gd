extends KinematicBody
class_name EntityBody


export var status_path: NodePath
export var skin_path: NodePath

onready var _status: Status = get_node(status_path)
onready var _skin: PlayerSkin = get_node(skin_path)
onready var _collision_mask: = _get_collision_mask()


func _ready() -> void:
	hide()
	_status.connect("health_depleated", self, "_on_health_depleated")


func _get_collision_mask() -> int:
	var collision_mask: int = 0
	for i in range(0, 31):
		collision_mask += pow(2, i) if get_collision_mask_bit(i) else 0
	return collision_mask


func _on_health_depleated() -> void:
	queue_free()


func handle_health_change(value: float) -> void:
	_status.change_health(value)


func handle_energy_change(value: float) -> void:
	_status.change_energy(value)


func interrupt() -> void:
	pass


func resume() -> void:
	pass

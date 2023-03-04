extends KinematicBody
class_name KinematicEntity


onready var movement: Movement = $Movement
onready var _status: Status = $Status
onready var _skin: PlayerSkin = $Skin
onready var _skills: = $Skills


func _ready() -> void:
	_status.connect("health_depleated", self, "_on_health_depleated")


func _on_health_depleated() -> void:
	queue_free()


puppetsync func handle_health_change(value: float) -> void:
	_status.change_health(value)


puppetsync func handle_energy_change(value: float) -> void:
	_status.change_energy(value)


sync func remove() -> void:
	NodeHelper.safe_queue_free(self)

extends Spatial
class_name Status


signal health_depleated()
signal energy_depleated()
signal cancel_depleated()

onready var _health_manager: StatusManager = $HealthManager
onready var _energy_manager: StatusManager = $EnergyManager


func change_health(value: float) -> void:
	_health_manager.update_current(value)


func change_energy(value: float) -> void:
	_energy_manager.update_current(value)


func _on_HealthManager_status_depleated() -> void:
	emit_signal("health_depleated")


func _on_EnergyManager_status_depleated() -> void:
	emit_signal("energy_depleated")

extends Spatial
class_name Status


signal health_depleated()
signal energy_depleated()
signal cast_depleated()

onready var _health_manager: StatusManager = $HealthManager
onready var _energy_manager: StatusManager = $EnergyManager
onready var _cast_manager: StatusManager = $CastManager

var _cast_timer: Timer


func _process(delta: float) -> void:
	if _cast_timer != null and _cast_timer.time_left > 0:
		_cast_manager.set_current_value(_cast_manager.max_value - _cast_timer.time_left)


func set_max_health(value: float) -> void:
	_health_manager.set_max_value(value)


func set_health(value: float) -> void:
	_health_manager.set_current_value(value)


func change_health(value: float) -> void:
	_health_manager.update_current(value)


func set_max_energy(value: float) -> void:
	_energy_manager.set_max_value(value)


func set_energy(value: float) -> void:
	_energy_manager.set_current_value(value)


func change_energy(value: float) -> void:
	_energy_manager.update_current(value)


func change_cast(timer: Timer) -> void:
	_cast_timer = timer
	_cast_manager.set_max_value(_cast_timer.time_left)
	_cast_timer.connect("timeout", self, "_on_cast_timer_timeout")


func _on_cast_timer_timeout() -> void:
	_reset_cast()


func cast_canceled() -> void:
	_reset_cast()


func _reset_cast() -> void:
	_cast_timer = null
	_cast_manager.reset()


func _on_HealthManager_status_depleated() -> void:
	emit_signal("health_depleated")


func _on_EnergyManager_status_depleated() -> void:
	emit_signal("energy_depleated")


func _on_CastManager_status_depleated() -> void:
	emit_signal("cast_depleated")

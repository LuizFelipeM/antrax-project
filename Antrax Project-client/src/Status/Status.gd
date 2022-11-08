extends Spatial


signal health_depleated()
signal energy_depleated()
signal cancel_depleated()


func _on_HealthManager_status_depleated() -> void:
	emit_signal("health_depleated")


func _on_EnergyManager_status_depleated() -> void:
	emit_signal("energy_depleated")

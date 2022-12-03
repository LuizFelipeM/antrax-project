extends Spatial


signal health_depleated()
signal energy_depleated()
signal cancel_depleated()

onready var healthbar: = $Healthbar/Viewport/Healthbar2D
onready var health: = $Health

onready var energybar: = $Energybar/Viewport/Energybar2D
onready var energy: = $Energy


func _ready() -> void:
	_initialize_healthbar()
	_initialize_energy_bar()


func _initialize_healthbar() -> void:
	health.connect("changed", healthbar, "set_value")
	health.connect("max_changed", healthbar, "set_max")
	health.initialize()


func _initialize_energy_bar() -> void:
	energy.connect("changed", energybar, "set_value")
	energy.connect("max_changed", energybar, "set_max")
	energy.initialize()


func _on_Health_depleted():
	emit_signal("health_depleated")


func _on_Energy_depleted():
	emit_signal("energy_depleated")

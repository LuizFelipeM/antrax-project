extends Spatial


onready var healthbar: = $Healthbar/Viewport/Healthbar2D
onready var health: = $Health

onready var energybar: = $Energybar/Viewport/Energybar2D
onready var energy: = $Energy


func _ready() -> void:
	initialize_healthbar()
	initialize_energy_bar()


func initialize_healthbar() -> void:
	health.connect("changed", healthbar, "set_value")
	health.connect("max_changed", healthbar, "set_max")
	health.initialize()


func initialize_energy_bar() -> void:
	energy.connect("changed", energybar, "set_value")
	energy.connect("max_changed", energybar, "set_max")
	energy.initialize()

extends Spatial


onready var healthbar: = $Healthbar
onready var energybar: = $Energybar


func _on_Mob_health_changed(health: int):
	healthbar.update(health)


func _on_Mob_energy_changed(energy: int):
	energybar.update(energy)

extends Spatial


onready var healthbar: = $Healthbar
onready var energybar: = $Energybar
onready var cancelationbar: = $Cancelationbar


func _on_Mob_health_changed(health: int):
	healthbar.update(health)


func _on_Mob_energy_changed(energy: int):
	energybar.update(energy)


func _on_cancel():
	cancelationbar.cancel()


func _on_start_cancel(max_timer: float):
	cancelationbar.max_time = max_timer

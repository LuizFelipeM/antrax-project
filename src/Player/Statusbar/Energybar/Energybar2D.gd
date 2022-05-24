extends TextureProgress


onready var energybar_3d: Energybar3D


func _ready() -> void:
	yield(owner, "ready")
	energybar_3d = get_parent().get_parent()
	value = energybar_3d.initial_energy
	max_value = energybar_3d.max_energy


func update_bar(amount: int) -> void:
	value = amount

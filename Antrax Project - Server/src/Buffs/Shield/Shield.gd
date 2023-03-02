extends Node


onready var shield_value: float = Buffs.get_buff("Shield").Value


func execute(target: Player) -> void:
	pass


func execute_on_damage(value: float) -> float:
	shield_value -= value
	return -shield_value if shield_value < 0 else 0.0


func remove() -> void:
#	rpc("remove") Fix later when having visual effect on clients
	NodeHelper.safe_queue_free(self)

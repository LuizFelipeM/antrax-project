extends Node


onready var damage: float = Buffs.get_buff("Burn").Value


func execute(target: Player) -> void:
	target.take_damage(damage)


func remove() -> void:
#	rpc("remove") Fix later when having visual effect on clients
	NodeHelper.safe_queue_free(self)

extends Node


onready var damage: float = Buffs.get_buff("Burn").Value


func execute(target: Player) -> void:
	target.deal_damage(damage)


func remove() -> void:
#	rpc("remove")
	NodeHelper.safe_queue_free(self)

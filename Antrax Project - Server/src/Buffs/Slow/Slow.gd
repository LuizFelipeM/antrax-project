extends Node


onready var target: Player = owner

var buff: Buff
var stat_modifier: StatModification


func execute(dto: ExecuteBuffDto) -> void:
	buff = Buffs.get_buff(dto.buff_id)
	stat_modifier = StatModification.new(
		buff.stat,
		buff.value,
		buff.value_type,
		buff.duration,
		target
	)
	
	get_tree().create_timer(buff.duration)\
		.connect("timeout", self, "_on_duration_timer_timeout")


func _on_duration_timer_timeout(is_to_remove: bool) -> void:
	stat_modifier.remove()
	remove()


func remove() -> void:
#	rpc("remove") Fix later when having visual effect on clients
	NodeHelper.safe_queue_free(self)

extends Node


onready var caster: Player = owner

var target: Player
var buff: Buff
var stat_modifier: StatModification


func execute(dto: ExecuteBuffDto) -> void:
	buff = Buffs.get_buff(dto.buff_id)
	target = dto.target
	stat_modifier = StatModification.new(
		buff.stat,
		buff.value,
		buff.value_type,
		buff.duration,
		target
	)
	
	target.is_silenced = true
	get_tree().create_timer(buff.duration)\
		.connect("timeout", self, "_on_duration_timer_timeout")


func _on_duration_timer_timeout() -> void:
	target.is_silenced = false
	stat_modifier.remove()
	remove()


func remove() -> void:
#	rpc("remove") Fix later when having visual effect on clients
	NodeHelper.safe_queue_free(self)

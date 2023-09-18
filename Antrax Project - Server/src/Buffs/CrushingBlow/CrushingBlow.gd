extends Node


export var armor_reduction_duration: = 3

onready var caster: Player = owner

var stat_modifier: StatModification
var target: Player
var buff: Buff


func execute(dto: ExecuteBuffDto) -> void:
	buff = Buffs.get_buff(dto.buff_id)
	stat_modifier = StatModification.new(
		buff.stat,
		buff.value,
		buff.value_type,
		armor_reduction_duration,
		dto.target
	)
	
	target = dto.target
	target.is_stuned = true
	get_tree().create_timer(buff.duration)\
		.connect("timeout", self, "_on_duration_timer_timeout")


func _on_duration_timer_timeout() -> void:
	target.is_stuned = false
	remove()


func remove() -> void:
#	rpc("remove") Fix later when having visual effect on clients
	NodeHelper.safe_queue_free(self)

extends Node


export var move_speed_duration: = 1.5

onready var target: Player = owner

var buff: Buff
var stat_modifier: StatModification


func execute(dto: ExecuteBuffDto) -> void:
	buff = Buffs.get_buff(dto.buff_id)
	stat_modifier = StatModification.new(
		buff.stat,
		buff.value,
		buff.value_type,
		move_speed_duration,
		dto.target
	)
	target.toggle_visibility()
	
	get_tree().create_timer(buff.duration)\
		.connect("timeout", self, "_on_duration_timer_timeout")


func _on_duration_timer_timeout() -> void:
	target.toggle_visibility()
	remove()


func remove() -> void:
#	rpc("remove") Fix later when having visual effect on clients
	NodeHelper.safe_queue_free(self)

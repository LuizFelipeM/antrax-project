extends Node


onready var target: Player = owner

var buff: Buff
var command: DamageCommand


func execute(dto: ExecuteBuffDto) -> void:
	buff = Buffs.get_buff(dto.buff_id)
	command = DamageCommand.new(
		buff.value,
		SkillType.SKILL,
		dto.caster
	)
	
	for d in range(1, buff.duration):
		get_tree().create_timer(d)\
			.connect("timeout", self, "_on_duration_timer_timeout", [d == buff.duration])


func _on_duration_timer_timeout(is_to_remove: bool) -> void:
	command.execute(target)
	if is_to_remove: remove()


func remove() -> void:
#	rpc("remove") Fix later when having visual effect on clients
	NodeHelper.safe_queue_free(self)

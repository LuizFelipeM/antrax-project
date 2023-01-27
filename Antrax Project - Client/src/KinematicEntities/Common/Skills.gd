extends Spatial
class_name Skills


const SKILLS: = {
	Bullet = preload("res://src/KinematicEntities/Skills/Bullet/Bullet.tscn"),
	Punch = preload("res://src/KinematicEntities/Skills/Punch/Punch.tscn")
}

onready var player: = owner


sync func cast_skill(skill_type: String, skill_name: String, origin: Transform) -> void:
	if SKILLS.has(skill_type):
		var instance: Spatial = SKILLS.get(skill_type).instance()
		instance.execute(skill_name, origin)
		add_child(instance)


sync func cast_started(cast_time: float) -> void:
	var timer: = NodeHelper.create_timer(cast_time, self)
	player._status.change_cast(timer)


sync func cancel_skill() -> void:
	player._status.cast_canceled()

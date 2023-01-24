extends CommonBasePlayer
class_name Skills


const SKILLS: = {
	Bullet = preload("res://src/KinematicEntities/Skills/Bullet/Bullet.tscn")
}


sync func cast_skill(skill_type: String, skill_name: String, origin: Transform) -> void:
	if SKILLS.has(skill_type):
		var instance: Spatial = SKILLS.get(skill_type).instance()
		instance.execute(skill_name, origin)
		add_child(instance)

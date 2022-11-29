extends AreaSkillInstance


var defuse_skill: = preload("res://generics/Skills/Defuse/Defuse.tscn")


func on_lifetime_timeout() -> void:
	print("TR win")


func _on_DeployedBomb_body_entered(body: PlayerControllers) -> void:
	body.skill_manager.handler.register("test", defuse_skill, { bomb = self })


func _on_DeployedBomb_body_exited(body: Node) -> void:
	body.skill_manager.handler.unregister("test")

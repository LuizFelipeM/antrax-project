extends RigidBody


const DURATION: = 45.0

var caster: Player


func execute(references: Dictionary) -> void:
	name = references.skill_name
	caster = references.caster


func _on_DurationTimer_timeout() -> void:
	# Implement the win cenario
	pass


func _on_DefuseArea_body_entered(body: Node) -> void:
	if body is Player and Teams.get_team(caster).name != Teams.get_team(body).name:
		toggle_skill(body)


func _on_DefuseArea_body_exited(body: Node) -> void:
	if body is Player and Teams.get_team(caster).name != Teams.get_team(body).name:
		toggle_skill(body)


func toggle_skill(body: Player) -> void:
	var deploy_defuse_skill: SkillContainer = body.skills.state_machine.get_node("DeployDefuse")
	deploy_defuse_skill.can_cast = not deploy_defuse_skill.can_cast


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)

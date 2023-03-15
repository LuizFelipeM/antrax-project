extends Spatial


const DURATION: = 45.0

var caster: Player


func _ready() -> void:
	GameState.connect("round_ended", self, "_on_round_ended")
	set_as_toplevel(true)


func execute(command: ExecuteSkillCommand) -> void:
	name = command.skill_name
	caster = command.caster
	caster.skills.state_machine.deploy_defuse.can_cast = false
	caster.hold_point.get_node("Bomb").remove()


func _on_DurationTimer_timeout() -> void:
	win_round()
	remove()


func _on_round_ended() -> void:
	remove()


func _on_DefuseArea_body_entered(body: Node) -> void:
	if body is Player and Teams.get_team(caster).name != Teams.get_team(body).name:
		toggle_skill(body)


func _on_DefuseArea_body_exited(body: Node) -> void:
	if body is Player and Teams.get_team(caster).name != Teams.get_team(body).name:
		toggle_skill(body)


func toggle_skill(body: Player) -> void:
	var deploy_defuse_skill: SkillContainer = body.skills.state_machine.deploy_defuse
	deploy_defuse_skill.can_cast = not deploy_defuse_skill.can_cast


func win_round() -> void:
	get_tree().get_root().get_node("Main/Game").spawn_bomb()
	GameState.end_round(1)


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)

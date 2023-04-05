extends SkillState
class_name SkillContainer


export(SkillType.TYPE) var skill_type: = SkillType.SKILL
export var can_cast: = true

var is_casting: = false
var cd_timer: SceneTreeTimer
var charges: int
var skill_scene: Resource
var skill: Skill


func _ready() -> void:
	yield(state_machine, "ready")
	state_machine.connect("transitioned", self, "_on_StateMachine_transitioned")
	if state_machine.player_skills.has(name):
		set_skill_and_attributes()
	else:
		can_cast = false


func set_skill_and_attributes(can_cast_skill: = true) -> void:
	can_cast = can_cast_skill
	skill_scene = Skills.get_scene(state_machine.player_skills[name])
	skill = Skills.get_skill(state_machine.player_skills[name])
	charges = skill.charges


func enter(msg: = {}) -> void:
	if can_cast and (skill.can_use_energy_cost_cd(player.stats.energy) or charges > 0):
		if charges == 0:
			player.change_energy(-skill.energy_cost_cd)
			energy_cd_reset()
		state_machine.transition_to(str(name, "/Cast"), msg)
	else:
		state_machine.transition_to("Idle")


func _on_StateMachine_transitioned(state_path: String, state_msg: = {}) -> void:
	var cast_path: = str(name, "/Cast")
	var execute_path: = str(name, "/Execute")
	
	match state_path:
		cast_path:
			is_casting = true
		execute_path:
			is_casting = false
			start_cooldown(skill.type_cd, skill.cd)
		"Cancel":
			if is_casting:
				is_casting = false
				start_cooldown(CdType.SINGLE, skill.cancel_cd)


func start_cooldown(type: int, time_sec: float) -> void:
	charges -= 1
	
	# Needs improvement, maybe changes to ba_speed works well
	var timer = get_tree()\
		.create_timer(time_sec * (1 - MathHelper.increasing_return(
			player.stats.ba_speed if is_basic_attack() else player.stats.cd_reduction
		)))
	timer.connect("timeout", self, "_on_CooldownTimer_timeout", [type])
	
	if type == CdType.ALL:
		if cd_timer != null:
			cd_timer.disconnect("timeout", self, "_on_CooldownTimer_timeout")
		cd_timer = timer


func energy_cd_reset() -> void:
	_on_CooldownTimer_timeout(skill.energy_type_cd)


func is_basic_attack() -> bool:
	return skill_type == SkillType.BASIC_ATTACK


func _on_CooldownTimer_timeout(type: int) -> void:
	match type:
		CdType.SINGLE:
			charges += 1
		CdType.ALL:
			charges = skill.charges
	
	if cd_timer != null:
		cd_timer = null

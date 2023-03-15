extends SkillState
class_name SkillContainer


enum CD_TYPE { ALL, SINGLE }

export(Skills.TYPE) var skill_type: = Skills.TYPE.SKILL
export var can_cast: = true

var is_casting: = false
var cd_timer: SceneTreeTimer
var cd_type: int
var cd_time: float # Must implement a CD reset cost using energy for some skills
var cancel_cd_time: float
var charges: int
var skill_scene: Resource
var skill_attributes: Dictionary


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
	skill_attributes = Skills.get_attributes(state_machine.player_skills[name])
	charges = skill_attributes.Charges
	cd_type = CD_TYPE[skill_attributes.CDType]
	cd_time = skill_attributes.CD
	cancel_cd_time = skill_attributes.CancelCD


func enter(msg: = {}) -> void:
	if charges > 0 and can_cast:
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
			start_cooldown(cd_type, cd_time)
		"Cancel":
			if is_casting:
				is_casting = false
				start_cooldown(CD_TYPE.SINGLE, cancel_cd_time)


func start_cooldown(type: int, time_sec: float) -> void:
	charges -= 1
	
	var timer = get_tree().create_timer(time_sec)
	timer.connect("timeout", self, "_on_CooldownTimer_timeout", [type])
	
	if type == CD_TYPE.ALL:
		if cd_timer != null:
			cd_timer.disconnect("timeout", self, "_on_CooldownTimer_timeout")
		cd_timer = timer


func _on_CooldownTimer_timeout(type: int) -> void:
	match type:
		CD_TYPE.SINGLE:
			charges += 1
		CD_TYPE.ALL:
			charges = skill_attributes.Charges
	
	if cd_timer != null:
		cd_timer = null

extends SkillState
class_name SkillContainer


enum CD_TYPE { ALL, SINGLE }

var is_casting: = false
var cd_timer: SceneTreeTimer
var cd_type: int
var cd_time: float
var cancel_cd_time: float
var charges: int


func _ready() -> void:
	yield(state_machine, "ready")
	state_machine.connect("transitioned", self, "_on_StateMachine_transitioned")
	charges = get_attributes().Charges
	cd_type = CD_TYPE[get_attributes().CDType]
	cd_time = get_attributes().CD
	cancel_cd_time = get_attributes().CancelCD


func get_scene() -> Resource:
	return Skills.get_scene(state_machine.player_skills[name])


func get_attributes() -> Dictionary:
	return Skills.get_attributes(state_machine.player_skills[name])


func enter(msg: = {}) -> void:
	if charges > 0:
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
			charges = get_attributes().Charges
	
	if cd_timer != null:
		cd_timer = null

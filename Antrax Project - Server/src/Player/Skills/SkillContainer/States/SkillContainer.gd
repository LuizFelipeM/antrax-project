extends SkillState
class_name SkillContainer


enum CD_TYPE { ALL, SINGLE }

var cd_timer: SceneTreeTimer
var cd_type: int
var charges: int


func _ready() -> void:
	yield(state_machine, "ready")
	state_machine.connect("transitioned", self, "_on_StateMachine_transitioned")
	charges = get_attributes().Charges
	cd_type = CD_TYPE[get_attributes().CDType]


func get_scene() -> Resource:
	return Skills.get_scene(state_machine.player_skills[name])


func get_attributes() -> Dictionary:
	return Skills.get_attributes(state_machine.player_skills[name])


func enter(msg: = {}) -> void:
	if charges > 0:
		state_machine.transition_to(str(name, "/Cast"), msg)
	else:
		state_machine.transition_to("Idle")


func _on_StateMachine_transitioned(state_name: String, state_msg: = {}) -> void:
	match state_name:
		"Execute":
			start_cooldown()
		"Cancel":
			start_cancel_cooldown()


func start_cancel_cooldown() -> void:
	charges -= 1
	
	get_tree().create_timer(get_attributes().CD)\
		.connect("timeout", self, "_on_CancelCooldownTimer_timeout")


func _on_CancelCooldownTimer_timeout() -> void:
	charges += 1


func start_cooldown() -> void:
	charges -= 1
	
	var timer = get_tree().create_timer(get_attributes().CD)
	timer.connect("timeout", self, "_on_CooldownTimer_timeout")
	
	if cd_type == CD_TYPE.ALL:
		if cd_timer != null:
			cd_timer.disconnect("timeout", self, "_on_CooldownTimer_timeout")
		cd_timer = timer


func _on_CooldownTimer_timeout() -> void:
	match cd_type:
		CD_TYPE.SINGLE:
			charges += 1
		CD_TYPE.ALL:
			charges = get_attributes().Charges
	
	if cd_timer != null:
		cd_timer = null

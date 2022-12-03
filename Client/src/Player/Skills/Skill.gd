extends Node


signal energy_received(new_energy)

onready var skill_lmb: = $LMB
onready var skill_rmb: = $RMB
onready var skill_space: = $Space
onready var skill_q: = $Q
onready var skill_r: = $R


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("skill_lmb"):
		skill_lmb.invoke(self)
	if event.is_action_pressed("skill_rmb"):
		skill_rmb.invoke(self)
	if event.is_action_pressed("skill_space"):
		pass
	if event.is_action_pressed("skill_q"):
		skill_q.invoke(self)
	if event.is_action_pressed("skill_r"):
		pass


func handle_energy(energy: float) -> void:
	emit_signal("energy_received", energy)

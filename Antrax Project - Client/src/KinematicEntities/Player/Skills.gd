extends Skills


const ACTIONS: = [
	"auto_attack",
	"skill_1", "skill_2", "skill_3", "skill_4", "skill_5",
	"deploy_defuse",
	"cancel",
	"throw"
]


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton or event is InputEventKey:
		for action in ACTIONS:
			if event.is_action_pressed(action):
				rpc_id(
					NetworkedMultiplayerENet.TARGET_PEER_SERVER,
					"cast",
					action,
					player._skin.cast_point.transform,
					player._skin.cast_point.global_transform
				)

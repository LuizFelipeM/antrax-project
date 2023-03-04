extends CommonBasePlayerSkills


const ACTIONS: = [
	"AutoAttack",
	"Skill1", "Skill2", "Skill3", "Skill4", "Skill5",
	"DeployDefuse",
	"Cancel",
	"Throw"
]


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton or event is InputEventKey:
		for action in ACTIONS:
			if event.is_action_pressed(action):
				rpc_id(NetworkedMultiplayerENet.TARGET_PEER_SERVER, "cast", action)

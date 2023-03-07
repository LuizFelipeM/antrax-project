extends Object
class_name Teams

enum { ENEMY, ALLY, BOTH }

const PROPS = {
	## Attackers
	TEAM_1 = { name = "team_1", collision_layer = 3 },
	
	## Defenders
	TEAM_2 = { name = "team_2", collision_layer = 4 }
}

static func get_team(target: Node) -> Dictionary:
	return PROPS.TEAM_1 if target.is_in_group(PROPS.TEAM_1.name) else PROPS.TEAM_2

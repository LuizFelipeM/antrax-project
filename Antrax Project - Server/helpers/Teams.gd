extends Object
class_name Teams

enum { ENEMY, ALLY, BOTH }

const AFFECT_ENEMY_LIST: = [ENEMY, BOTH]
const AFFECT_ALLY_LIST: = [ALLY, BOTH]

const PROPS = {
	## Attackers
	TEAM_1 = { name = "team_1", collision_layer = 3, hex_collision_layer = 0x3 },
	
	## Defenders
	TEAM_2 = { name = "team_2", collision_layer = 4, hex_collision_layer = 0x4 }
}

static func get_team(target: Node) -> Dictionary:
	return PROPS.TEAM_1 if target.is_in_group(PROPS.TEAM_1.name) else PROPS.TEAM_2


static func are_enemies(player_1: Node, player_2: Node) -> bool:
	return get_team(player_1).name != get_team(player_2).name


static func are_allies(player_1: Node, player_2: Node) -> bool:
	return get_team(player_1).name == get_team(player_2).name

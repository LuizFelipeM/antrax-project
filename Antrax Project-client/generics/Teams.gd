extends Node
class_name Teams


const PROPS = {
	TEAM_1 = { name = "team_1", collision_layer = 3 },
	TEAM_2 = { name = "team_2", collision_layer = 4 }
}


static func get_team(entity: EntityBody) -> Dictionary:
	for props_key in PROPS.keys():
		if entity.is_in_group(PROPS[props_key].name):
			return PROPS[props_key]
	assert(true, "Team does not exist")
	return {}


static func get_enemy_team(entity: EntityBody) -> Dictionary:
	for props_key in PROPS.keys():
		if entity.is_in_group(PROPS[props_key].name):
			match props_key:
				"TEAM_1":
					return PROPS.TEAM_2
				"TEAM_2":
					return PROPS.TEAM_1
	assert(true, "Team does not exist")
	return {}

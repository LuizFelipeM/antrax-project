extends Object
class_name StatsHelper


enum NAMES {
	shield,
	health,
	energy,
	gold,
	move_speed,
	armor,
	ba_speed,
	ba_damage,
	ba_pen,
	cd_reduction,
	skill_armor,
	skill_damage,
	skill_pen,
}


static func enum_to_string(enum_name: int) -> String:
	return NAMES.keys()[enum_name]

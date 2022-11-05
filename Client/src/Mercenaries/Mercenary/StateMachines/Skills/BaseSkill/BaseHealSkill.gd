extends BaseSkill
class_name BaseHealSkill


enum HealType {SELF, ALLIES, BOTH, ALL} # HealType ALL heals enemies too

export var heal_per_charge: int = 0
export(HealType) var heal_type


func _on_body_entered(body: Node) -> void:
	if heal_per_charge > 0:
		match heal_type:
			HealType.SELF:
				if _caller.has_method("handle_heal"):
					_caller.handle_heal(heal_per_charge)
			HealType.ALL:
				if body.has_method("handle_heal"):
					body.handle_heal(heal_per_charge)
			_:
				if body.has_method("handle_heal") and body.is_in_group("ally"):
					body.handle_heal(heal_per_charge)
		on_hit_gain_energy()

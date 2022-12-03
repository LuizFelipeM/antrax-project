extends BaseSkill
class_name BaseDamageSkill


export var damage_per_charge: int = 0


func _on_body_entered(body: Node) -> void:
	if body.has_method("handle_hit") and damage_per_charge > 0 and body.is_in_group("enemy"):
		body.handle_hit(damage_per_charge)
		on_hit_gain_energy()

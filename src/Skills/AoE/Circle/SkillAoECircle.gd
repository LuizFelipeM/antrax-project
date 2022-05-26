extends Skill


func _on_SkillAoECircle_body_entered(body: Node):
	print("hit")
	_on_body_entered(body)
	

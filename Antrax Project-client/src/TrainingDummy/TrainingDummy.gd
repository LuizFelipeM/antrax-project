extends EntityBody


export var skill: PackedScene
export var shoot_cd: = 0
export var should_die: = true

onready var timer: = $Timer


func _ready() -> void:
	if shoot_cd > 0:
		timer.start(shoot_cd)


func _on_health_depleated() -> void:
	if should_die:
		queue_free()
	else:
		_handle_health_change(100)


func _on_ShooterTimer_timeout() -> void:
	var skill_instance = skill.instance()
	get_parent().add_child(skill_instance)
	
	skill_instance.set_caller(self)
	skill_instance.transform = _skin.cast_point.global_transform
	skill_instance.velocity = -skill_instance.transform.basis.z

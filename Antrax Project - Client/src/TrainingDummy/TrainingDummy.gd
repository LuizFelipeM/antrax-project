extends EntityBody


var base_skill: = preload("res://generics/Skills/SkillWrapper/SkillWrapper.tscn")

export var skill: PackedScene
export var shoot_cd: = 0
export var should_die: = true

onready var timer: = $Timer
onready var skill_wrapper: SkillWrapper = base_skill.instance()


func _ready() -> void:
	if skill:
		skill_wrapper.caller = self
		skill_wrapper.skill = skill
		add_child(skill_wrapper)
	if shoot_cd > 0:
		timer.start(shoot_cd)


func _on_health_depleated() -> void:
	if should_die:
		queue_free()
	else:
		handle_health_change(100)


func _on_Timer_timeout() -> void:
	if skill:
		skill_wrapper.execute()


func _on_cast_started(cast_timer: Timer, slow: float) -> void:
	_status.change_cast(cast_timer)


func _on_cast_ended() -> void:
	pass

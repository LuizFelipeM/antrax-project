extends Spatial


export var _range: = 20
var _direction: Vector3
var _caster: Player


func _physics_process(delta: float) -> void:
	var velocity: = _direction * _range
	_caster.move_and_slide(velocity, Vector3.UP)


func execute(dto: ExecuteSkillDto) -> void:
	name = dto.skill_name
	_direction = -dto.caster.global_transform.basis.z
	_caster = dto.caster


# Make it aquire a target when hit something


func _on_DurationTimer_timeout() -> void:
	remove()


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)

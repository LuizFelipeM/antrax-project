extends RigidBody


export var skill: PackedScene
export var should_shoot: = false
export var should_die: = true

onready var status: = $Status
onready var timer: = $ShooterTimer
onready var cast_point: = $CastPoint


func _ready() -> void:
	if should_shoot:
		timer.start(2)


func handle_hit(damage: float) -> void:
	print("Hit")
	status.health.current -= damage


func handle_energy(energy: float) -> void:
	status.energy.current += energy


func _on_Status_health_depleated() -> void:
	if should_die:
		queue_free()
	else:
		status.health.current = 100


func _on_ShooterTimer_timeout() -> void:
	var skill_instance = skill.instance()
	get_parent().add_child(skill_instance)
	
	skill_instance.set_caller(self)
	skill_instance.transform = cast_point.global_transform
	skill_instance.velocity = -skill_instance.transform.basis.z

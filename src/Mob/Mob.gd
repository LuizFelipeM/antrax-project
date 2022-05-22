extends RigidBody

onready var healthbar: = $Healthbar

export var should_die: = true

var max_health: = 100
var health: = 100


func _input(event: InputEvent) -> void:
	reduce_health()


func reduce_health() -> void:
	if Input.is_action_pressed("skill_lmb"):
		health -= 10
		healthbar.update(health)
		if health <= 0:
			if should_die:
				queue_free()
			else:
				health = 100

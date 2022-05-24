extends RigidBody


signal health_changed(health)
signal energy_changed(energy)

export var should_die: = true

var energy: = 0
var health: = 100


func on_SimpleShot_body_entered() -> void:
	reduce_health()


func handle_hit(damage: float) -> void:
	health -= damage
	emit_signal("health_changed", health)
	if health <= 0:
		if should_die:
			queue_free()
		else:
			health = 100


func reduce_health() -> void:
	health -= 10
	emit_signal("health_changed", health)
	if health <= 0:
		if should_die:
			queue_free()
		else:
			health = 100
	
func increase_energy():
	energy += 10
	emit_signal("energy_changed", energy)

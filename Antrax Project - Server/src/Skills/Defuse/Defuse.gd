extends Spatial


const BOMB: = preload("res://src/Map/Bomb/Bomb.tscn")
const DURATION: = 0

var caster: Player


func execute(references: Dictionary) -> void:
	name = references.skill_name
	caster = references.caster


func _on_DurationTimer_timeout() -> void:
	win_round()
	remove()


func remove() -> void:
#	rpc("remove")
	NodeHelper.safe_queue_free(self)


func win_round() -> void:
	var instance: RigidBody = BOMB.instance()
	var game: = get_node("/root/Main/Game")
	instance.global_transform = game.objective_start.global_transform
	game.add_child(instance)
	GameState.end_round(2)

extends Spatial


const BOMB: = preload("res://src/Bombs/WorldBomb/Bomb.tscn")
const DURATION: = 0

var caster: Player


func execute(command: ExecuteSkillCommand) -> void:
	name = command.skill_name
	caster = command.caster


func _on_DurationTimer_timeout() -> void:
	win_round()
	remove()


func win_round() -> void:
	get_tree().get_root().get_node("Main/Game").spawn_bomb()
	GameState.end_round(2)


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)

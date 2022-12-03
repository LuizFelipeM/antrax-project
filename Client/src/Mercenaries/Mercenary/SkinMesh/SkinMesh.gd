extends Spatial
class_name SkinMesh
# Controls the animation tree's transitions for this animated character.

# # It has a signal connected to the player state machine, and uses the resulting
# state names to translate them into the states for the animation tree.


enum MovesStates {IDLE, WALK, WALK_SHOOT}
enum SkillsStates {LMB, RMB, Q, SPACE, R}

onready var animation_tree: AnimationTree = $AnimationTree
onready var _playback: AnimationNodeStateMachinePlayback = animation_tree["parameters/playback"]

var move_direction: = Vector3.ZERO setget set_move_direction
var is_moving: = false setget set_is_moving


func _ready() -> void:
	animation_tree.active = true


func set_move_direction(direction: Vector3) -> void:
	move_direction = direction
#	animation_tree["parameters/walk/blend_position"] = direction.length()


func set_is_moving(value: bool) -> void:
	is_moving = value
#	animation_tree["parameters/conditions/is_moving"] = value


func moves_transition(state_id: int) -> void:
	match state_id:
		MovesStates.IDLE:
			_playback.travel("Idle")
		MovesStates.WALK:
			_playback.travel("Walk")
		MovesStates.WALK_SHOOT:
			_playback.travel("WalkLMB")
		_:
			_playback.travel("Idle")

func skills_transition(state_id: int) -> void:
	match state_id:
		SkillsStates.LMB:
			_playback.travel("LMB")
		SkillsStates.RMB:
			_playback.travel("RMB")
		SkillsStates.Q:
			_playback.travel("Q")
		SkillsStates.SPACE:
			_playback.travel("Space")
		SkillsStates.R:
			_playback.travel("R")

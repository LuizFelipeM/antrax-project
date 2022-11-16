extends Spatial
class_name PlayerSkin
# Controls the animation tree's transitions for this animated character.

# # It has a signal connected to the player state machine, and uses the resulting
# state names to translate them into the states for the animation tree.
enum States {IDLE, RUN, AIR, LAND, DASH}
enum WalkStates {BACKWARD, FORWARD, LEFT, RIGHT}

# Change to tool script and add cast point as a _get_configuration_warning warning
#export var cast_point_path: NodePath
#onready var cast_point: = get_node(cast_point_path)
onready var cast_point: Position3D = $CastPoint
onready var hold_point: Spatial = $HoldPoint
onready var animation_tree: AnimationTree = $AnimationTree
#onready var _playback: AnimationNodeStateMachinePlayback = animation_tree["parameters/playback"]

var move_direction: = Vector3.ZERO setget set_move_direction
var is_moving: = false setget set_is_moving


func _ready() -> void:
	animation_tree.active = true


func set_move_direction(direction: Vector3) -> void:
	move_direction = direction
#	animation_tree["parameters/move_ground/blend_position"] = direction.length()


func set_is_moving(value: bool) -> void:
	is_moving = value
#	animation_tree["parameters/conditions/is_moving"] = value


func transition_to(state_id: int) -> void:
	match state_id:
		States.IDLE:
#			_playback.travel("idle")
			pass
		States.LAND:
#			_playback.travel("land")
			pass
		States.RUN:
#			_playback.travel("move_ground")
			pass
		States.AIR:
#			_playback.travel("jump")
			pass
		_:
#			_playback.travel("idle")
			pass

func walk_transition_to(state_id: int) -> void:
	match state_id:
		WalkStates.BACKWARD:
			# _playback.travel("walk_backward")
#			_playback.travel("move_ground")
			pass
		WalkStates.FORWARD:
			# _playback.travel("walk_forward")
#			_playback.travel("move_ground")
			pass
		WalkStates.LEFT:
			# _playback.travel("walk_left")
#			_playback.travel("idle")
			pass
		WalkStates.RIGHT:
			# _playback.travel("walk_right")
#			_playback.travel("idle")
			pass

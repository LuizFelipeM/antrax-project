extends Object
class_name ExecuteSkillCommand


var transform: Transform
var global_transform: Transform
var caster: Player
var skill_name: String
var object_states: ObjectStates


func _init(transform: Transform, global_transform: Transform) -> void:
	self.transform = transform
	self.global_transform = global_transform

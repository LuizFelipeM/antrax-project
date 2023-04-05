extends Object
class_name ExecuteSkillDto


var transform: Transform
var global_transform: Transform
var mouse_coordinates: Vector3
var caster: Player
var skill_name: String
var object_states: ObjectStates


func _init(transform: Transform, global_transform: Transform, mouse_coordinates: Vector3) -> void:
	self.transform = transform
	self.global_transform = global_transform
	self.mouse_coordinates = mouse_coordinates

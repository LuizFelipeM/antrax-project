extends Object
class_name ExecuteSkillCommand


var name: String
var global_transform: Transform
var transform: Transform
var player: KinematicEntity


func _init(name: String, global_transform: Transform, transform: Transform, player: KinematicEntity) -> void:
	self.name = name
	self.global_transform = global_transform
	self.transform = transform
	self.player = player

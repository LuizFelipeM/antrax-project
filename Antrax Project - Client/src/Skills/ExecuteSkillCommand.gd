extends Object
class_name ExecuteSkillCommand


var name: String
var transform: Transform
var player: KinematicEntity


func _init(name: String, transform: Transform, player: KinematicEntity) -> void:
	self.name = name
	self.transform = transform
	self.player = player

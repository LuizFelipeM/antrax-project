extends Object
class_name ExecuteBuffDto


var buff_id: String
var caster: Player
var target: Player


func _init(buff_id: String, caster: Player, target: Player) -> void:
	self.buff_id = buff_id
	self.caster = caster
	self.target = target

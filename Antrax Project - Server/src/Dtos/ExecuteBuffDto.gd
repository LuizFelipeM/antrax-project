extends Object
class_name ExecuteBuffDto


var buff_id: String
var caster: Player
var mouse_coordinates: Vector3


func _init(buff_id: String, caster: Player, mouse_coordinates: Vector3) -> void:
	self.buff_id = buff_id
	self.caster = caster
	self.mouse_coordinates = mouse_coordinates

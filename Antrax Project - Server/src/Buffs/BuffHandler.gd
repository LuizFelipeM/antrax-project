extends Node
class_name BuffHandler


var _attributes: Dictionary
var _target: Player
var _buff: Node


func _init(target: Player, buff_name: String) -> void:
	_target = target
	_attributes = Buffs.get_buff(buff_name)
	_buff = Buffs.get_scene(buff_name).instance()
	_start_execution()


func _start_execution() -> void:
	_target.add_buff(_buff)
	
	match Buffs[_attributes.Type]:
		Buffs.P_SECOND:
			for s in range(1, _attributes.Duration):
				var timer: = _target.get_tree().create_timer(s)
				timer.connect("timeout", _buff, "execute", [_target])
				
				if s >= _attributes.Duration:
					timer.connect("timeout", _buff, "remove")
				timer = null
		
		Buffs.INSTANTLY:
			_buff.execute(_target)
			_target.get_tree().create_timer(_attributes.Duration)\
				.connect("timeout", _buff, "remove")

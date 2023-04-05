extends Node
class_name BuffHandler


#var _attributes: Dictionary
var _buff: Buff
var _target: Player
var _buff_scene: Node


func _init(target: Player, buff: Buff) -> void:
	_target = target
	_buff = buff
	_buff_scene = Buffs.get_scene(buff.id).instance()
	_start_execution()


func _start_execution() -> void:
	_target.add_buff(_buff_scene)
	
	match _buff.type:
		Buff.P_SECOND:
			for s in range(1, _buff.duration):
				var timer: = _target.get_tree().create_timer(s)
				timer.connect("timeout", _buff_scene, "execute", [_target])
				
				if s >= _buff_scene.duration:
					timer.connect("timeout", _buff_scene, "remove")
				timer = null
		
		Buff.INSTANTLY:
			_buff_scene.execute(_target)
			_target.get_tree().create_timer(_buff_scene.duration)\
				.connect("timeout", _buff_scene, "remove")

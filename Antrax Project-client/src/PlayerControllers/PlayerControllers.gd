extends EntityBody
class_name PlayerControllers


onready var camera: IsometricCamera = $IsometricCamera
onready var state_machine: StateMachine = $StateMachine

var shot: = preload("res://generics/Skills/Shot/Shot.tscn")
var aoe: = preload("res://generics/Skills/AoE/AoE.tscn")

var can_shoot: = true
var can_punch: = true


func ready() -> void:
	show()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("lmb") and can_shoot:
		can_shoot = false
		var instance: BaseSkill = shot.instance()
		add_child(instance)
		instance.connect("cooldown_timeout", self, "_on_shot_timeout")
		instance.execute(self)
	
	if event.is_action_pressed("rmb") and can_punch:
		can_punch = false
		var instance: = aoe.instance()
		add_child(instance)
		instance.connect("cooldown_timeout", self, "_on_punch_timeout")
		instance.execute(self)


func _on_shot_timeout() -> void:
	can_shoot = true


func _on_punch_timeout() -> void:
	can_punch = true

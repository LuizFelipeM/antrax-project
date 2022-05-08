extends Node
class_name MiddleScreenPositionDto


var absolute: = Vector2.ZERO
var relative: = Vector2.ZERO


func _init(position_absolute: Vector2, position_relative: Vector2):
    absolute = position_absolute
    relative = position_relative
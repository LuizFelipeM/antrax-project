extends Node
class_name MouseCoordinates


var absolute: = Vector2.ZERO
var relative: = Vector3.ZERO


func _init(coordinates_absolute: Vector2, coordinates_relative: Vector3):
    absolute = coordinates_absolute
    relative = coordinates_relative
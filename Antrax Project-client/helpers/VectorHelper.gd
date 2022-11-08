extends Node
class_name VectorHelper


static func vec2_to_vec3(vec: Vector2, axis: = Vector3.AXIS_Y, is_y_inverted: = false, value: = 0) -> Vector3:
	var array: = [vec.x, vec.y] if not is_y_inverted else [vec.y, vec.x]
	array.insert(axis, value)
	return Vector3(array[0], array[1], array[2])


static func vec3_to_vec2(vec: Vector3, axis: = Vector3.AXIS_Y, is_y_inverted: = false) -> Vector2:
	var array: = [vec.x, vec.y, vec.z] if not is_y_inverted else [vec.y, vec.x, vec.z]
	array.remove(axis)
	return Vector2(array[0], array[1])

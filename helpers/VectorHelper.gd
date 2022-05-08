extends Node
class_name VectorHelper


static func vec2_to_vec3(vec: Vector2, axis: = Vector3.AXIS_Y, value: = 0) -> Vector3:
	var array: = [vec.x, vec.y]
	array.insert(axis, value)
	return Vector3(array[0], array[1], array[2])


static func inverted_vec2_to_vec3(vec: Vector2, axis: = Vector3.AXIS_Y, value: = 0) -> Vector3:
	var array: = [vec.y, vec.x]
	array.insert(axis, value)
	return Vector3(array[0], array[1], array[2])


static func vec3_to_vec2(vec: Vector3, axis: = Vector3.AXIS_Y) -> Vector2:
	var array: = [vec.x, vec.y, vec.z]
	array.remove(axis)
	return Vector2(array[0], array[1])


static func inverted_vec3_to_vec2(vec: Vector3, axis: = Vector3.AXIS_Y) -> Vector2:
	var array: = [vec.y, vec.x, vec.z]
	array.remove(axis)
	return Vector2(array[0], array[1])

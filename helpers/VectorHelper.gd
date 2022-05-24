extends Node
class_name VectorHelper


static func vec2_to_vec3(vec: Vector2, axis: int, value, is_y_inverted: bool) -> Vector3:
	var array
	if is_y_inverted:
		array = [vec.x, vec.y * -1]
	else:
		array = [vec.y, vec.x * -1]
	array.insert(axis, value)
	return Vector3(array[0], array[1], array[2])

static func vec3_to_vec2(vec: Vector3, axis: int, is_y_inverted: bool) -> Vector2:
	var array = [vec.x, vec.y, vec.z]
	if is_y_inverted:
		array.x = vec.x
		array.y = vec.y * -1
	else:
		array.x = vec.y
		array.y = vec.x * -1
	array.remove(axis)
	return Vector2(array[0], array[1])

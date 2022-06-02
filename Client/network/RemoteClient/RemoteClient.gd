extends Node


var _id: int setget set_id
var test: String


func set_id(id: int) -> void:
	_id = id


remote func test_call(value):
	Network.test = "Test call " + str(value)

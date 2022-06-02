extends Node


var _id: int setget set_id
var test: String


func set_id(id: int) -> void:
	_id = id

remote func register_player(nickname: String, id: String) -> void:
	Logger.info("[RemoteClient] [register_player] nickname " + nickname + " and id " + id)


remote func test_call(value):
	test = "Test call " + str(value)

extends Node
class_name RemoteClient


var _id: int setget set_id


func set_id(id: int) -> void:
	_id = id


func change_team(team: int) -> void:
	rpc_id(NetworkedMultiplayerPeer.TARGET_PEER_SERVER, "change_team", team)


func ready_to_play(is_ready: bool) -> void:
	rpc_id(NetworkedMultiplayerPeer.TARGET_PEER_SERVER, "ready_to_play", is_ready)

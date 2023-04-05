extends Node


onready var _items: Dictionary = GDSheets.sheet("Items")

var items_attributes: = {}


func _ready() -> void:
	Network.connect("successfuly_connected_to_server", self, "_on_successfuly_connected_to_server")


func _on_successfuly_connected_to_server() -> void:
	if items_attributes.empty():
		rpc_id(NetworkedMultiplayerENet.TARGET_PEER_SERVER, "load_attributes", Network.own_player_id)


func get_all() -> Dictionary:
	return _items


func get_item(item_id: String) -> Dictionary:
	var item: Dictionary = _items[item_id]
	item.Id = item_id
	return item


func has(item_id: String) -> bool:
	return _items.has(item_id)


func get_attributes(item_id: String) -> Dictionary:
	return items_attributes[item_id]


sync func callback_attributes(items_attributes: Dictionary) -> void:
	self.items_attributes = items_attributes

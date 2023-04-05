extends Node

signal attributes_reloaded()

onready var _items: Dictionary = GDSheets.sheet("Items")


func get_item(item_id: String) -> Item:
	if not _items.has(item_id): return null
	return Item.new(item_id, _items[item_id])


func reload_attributes() -> void:
	_items = GDSheets.sheet("Items")
	emit_signal("attributes_reloaded")


remote func load_attributes(id: int) -> void:
	var items: = _items.duplicate(true)
	for key in items.keys(): items[key].erase("Name")
	rpc_id(id, "callback_attributes", items)

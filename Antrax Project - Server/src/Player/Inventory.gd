extends Node


signal items_changed()

## Array of Item type
var items: = []
var items_ids: = []
var _last_command: InventoryChangeCommand


func add(item: Item) -> void:
	if items.size() >= 5: return
	
	items.append(item)
	items_ids.append(item.id)
	emit_signal("items_changed")
	rset("items", items_ids)


func remove(item_id: String) -> void:
	for i in range(items.size()-1, -1, -1):
		if item_id == items[i].id:
			items.remove(i)
	
	items_ids.erase(item_id)
	emit_signal("items_changed")
	rset("items", items_ids)


func undo() -> void:
	if _last_command != null:
		_last_command.undo()
		_last_command = null


func set_last_command(command: InventoryChangeCommand) -> void:
	_last_command = command

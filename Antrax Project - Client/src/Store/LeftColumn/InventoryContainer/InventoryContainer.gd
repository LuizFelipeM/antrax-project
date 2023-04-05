extends HBoxContainer


signal item_selected(item_id)

var player: Player


func _ready() -> void:
	set_process(false)


func _process(delta: float) -> void:
	if player == null: return
	
	var items: Array = player.inventory.items
	for i in range(0, 5):
		var slot: = get_child(i)
		if items.size() >= (i + 1):
			var item: = Items.get_item(items[i])
			if not item.Image.empty():
				slot.set_icon(ResourceLoader.load(item.Image))
			NodeHelper.safe_connect(slot, "pressed", self, "_on_ItemButton_pressed", [items[i]])
		else:
			slot.set_icon(null)
			NodeHelper.safe_disconnect(slot, "pressed", self, "_on_ItemButton_pressed")


func _on_ItemButton_pressed(item_id: String) -> void:
	emit_signal("item_selected", item_id)


func _on_InventoryContainer_visibility_changed() -> void:
	set_process(is_visible_in_tree())
	
	if player == null and is_visible_in_tree():
		player = get_tree()\
			.get_root()\
			.get_node(str("Main/Game/Players/", Network.own_player_id))

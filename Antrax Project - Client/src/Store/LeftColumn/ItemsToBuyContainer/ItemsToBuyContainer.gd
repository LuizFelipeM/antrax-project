extends ScrollContainer


signal item_selected(item_id)

const item_button: = preload("res://src/Store/ItemButton/ItemButton.tscn")

onready var items_to_buy_container: = $ItemsToBuy


func _ready() -> void:
	for child in items_to_buy_container.get_children():
		items_to_buy_container.remove_child(child)
		NodeHelper.safe_queue_free(child)
	
	var all_items: = Items.get_all()
	for id in all_items.keys():
		var item: Dictionary = all_items[id]
		var instance: = item_button.instance()
		instance.name = id
		items_to_buy_container.add_child(instance)
		instance.connect("pressed", self, "_on_ItemButton_pressed", [id])
		if not item.Image.empty():
			instance.set_icon(ResourceLoader.load(item.Image))


func _on_ItemButton_pressed(item_id: String) -> void:
	emit_signal("item_selected", item_id)

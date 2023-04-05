extends ItemCommand
class_name ItemBuyCommand


var item: Item


func _init(target: Player, item: Item).(target, item) -> void:
	pass


func execute() -> void:
	if target.stats.gold < item.price or target.inventory.items_ids.has(item.id):
		return
	
	target.change_gold(-item.price)
	target.inventory.add(item)
	set_last_command()


func undo() -> void:
	target.change_gold(item.price)
	target.inventory.remove(item.id)

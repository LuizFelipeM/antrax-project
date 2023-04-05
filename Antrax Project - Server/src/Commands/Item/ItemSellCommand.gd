extends ItemCommand
class_name ItemSellCommand


var item: Item
var sell_percentage: = 0.65


func _init(target: Player, item: Item).(target, item) -> void:
	pass


func execute() -> void:
	target.change_gold(get_sell_price())
	target.inventory.remove(item.id)
	set_last_command()


func undo() -> void:
	if target.stats.gold < get_sell_price(): return
	
	target.change_gold(-get_sell_price())
	target.inventory.add(item)


func get_sell_price() -> int:
	return int(item.price * sell_percentage)

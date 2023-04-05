extends InventoryChangeCommand
class_name ItemCommand


func _init(target: Player, item: Item).(target) -> void:
	self.item = item


func set_last_command() -> void:
	target.inventory.set_last_command(self)

extends InventoryChangeCommand
class_name InventoryUndoCommand


func _init(target: Player).(target) -> void:
	pass


func execute() -> void:
	target.inventory.undo()

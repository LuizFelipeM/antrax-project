extends Node


export var players_path: NodePath

onready var players: = get_node(players_path)


remote func buy(id: int, item_id: String) -> void:
	var player: Player = players.get_node_or_null(str(id))
	if player == null: return
	
	var item: = Items.get_item(item_id)
	var buy_command: = ItemBuyCommand.new(player, item)
	buy_command.execute()


remote func sell(id: int, item_id: String) -> void:
	var player: Player = players.get_node_or_null(str(id))
	if player == null: return
	
	var item: = Items.get_item(item_id)
	var sell_command: = ItemSellCommand.new(player, item)
	sell_command.execute()


remote func undo(id: int) -> void:
	var player: Player = players.get_node_or_null(str(id))
	if player == null: return
	
	var undo_command: = InventoryUndoCommand.new(player)
	undo_command.execute()

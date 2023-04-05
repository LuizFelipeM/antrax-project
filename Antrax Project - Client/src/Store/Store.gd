extends Popup


enum TYPE { BUY, SELL }

onready var buy_and_sell_button: Button = $AspectRatioContainer/MarginContainer/PanelContainer/MarginContainer/HBoxContainer/RightColumn/ActionsContainer/"%BuyAndSellButton"
onready var info_container: = $AspectRatioContainer/MarginContainer/PanelContainer/MarginContainer/HBoxContainer/RightColumn/ItemInfoContainer

var type: int
var selected_item: = {}


func _unhandled_input(event: InputEvent) -> void:
	# Fix to let the Store be opened only before the match begins
	if event.is_action_pressed("ToggleStore"):
		if visible:
			hide()
		else:
			popup()


func _on_UndoButton_pressed() -> void:
	rpc_id(NetworkedMultiplayerENet.TARGET_PEER_SERVER, "undo", Network.own_player_id)


func _on_BuyAndSellButton_pressed() -> void:
	rpc_id(
		NetworkedMultiplayerENet.TARGET_PEER_SERVER,
		"buy" if type == TYPE.BUY else "sell",
		Network.own_player_id,
		selected_item.Id
	)
	
	if type == TYPE.SELL:
		buy_and_sell_button.disabled = true
		set_selected_item({})


func _on_ItemsToBuyContainer_item_selected(item_id: String) -> void:
	type = TYPE.BUY
	buy_and_sell_button.text = "Comprar"
	buy_and_sell_button.disabled = false
	set_selected_item(Items.get_item(item_id))


func _on_InventoryContainer_item_selected(item_id: String) -> void:
	type = TYPE.SELL
	buy_and_sell_button.text = "Vender"
	buy_and_sell_button.disabled = false
	set_selected_item(Items.get_item(item_id))


func set_selected_item(new_selected_item: Dictionary) -> void:
	selected_item = new_selected_item
	info_container.set_selected_item(selected_item)

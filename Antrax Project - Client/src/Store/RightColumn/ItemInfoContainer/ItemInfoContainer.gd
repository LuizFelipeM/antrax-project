extends VBoxContainer


onready var name_label: = $Name
onready var image: = $Image
onready var price_label: = $Price/Value
onready var status_label: = $Status
onready var description: = $Description


func _ready() -> void:
	_reset()


func set_selected_item(selected_item: = {}) -> void:
	_reset()
	
	if selected_item:
		name_label.text = selected_item.Name
		image.texture = ResourceLoader.load(selected_item.Image)
		
		var attributes: = Items.get_attributes(selected_item.Id)
		price_label.text = str(attributes.Price)
		
		var keys: = attributes.keys()
		for i in range(0, keys.size()):
			var key = keys[i]
			if (
				key == "Price" or
				key == "Buff" or
				int(attributes[key]) <= 0.0
			):
					continue
			status_label.text += str(key, ": ", attributes[key], "\n" if (i % 2) == 0 else "    ")
		description.text = ""


func _reset() -> void:
	name_label.text = ""
	image.texture = null
	price_label.text = ""
	status_label.text = ""
	description.text = ""

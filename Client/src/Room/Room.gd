extends Control


func _on_Character1_pressed():
	_change_selected_character(Color("#cd00ff"))


func _on_Character2_pressed():
	_change_selected_character(Color("#e20000"))


func _on_Character3_pressed():
	_change_selected_character(Color("#0049bb"))


func _change_selected_character(color: Color) -> void:
	var char_img: = $Main/CharacterSelection/Background/SelectedCharacter/CharacterImg
	char_img.color = color

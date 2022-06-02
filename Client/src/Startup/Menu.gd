extends Control


var _nickname: = ""


func _on_NicknameText_text_changed(nickname: String) -> void:
	_nickname = nickname


func _on_Create_pressed() -> void:
	pass


func _on_Join_pressed() -> void:
	if _nickname == "":
		return
	Network.connect_to_server(_nickname)
	_load_room()


func _load_room() -> void:
	get_tree().change_scene("res://src/Room/Room.tscn")

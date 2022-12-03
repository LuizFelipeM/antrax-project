tool
extends EditorPlugin

var panel

func _enter_tree():
	var editor_node = get_tree().get_root().get_child(0)
	var gui_base = editor_node.get_gui_base()
	var icon_transition = gui_base.get_icon("TransitionSync", "EditorIcons") #ToolConnect
	var icon_transition_auto = gui_base.get_icon("TransitionSyncAuto", "EditorIcons")

	panel = PanelContainer.new()
	var b = TextureButton.new();
	b.texture_normal = icon_transition
	b.texture_pressed = icon_transition_auto
	b.connect("pressed", self, "_button_pressed")
	panel.add_child(b)
	add_control_to_container(CONTAINER_TOOLBAR, panel)

	_add_settings()

func _button_pressed():
	var clientCount : int = ProjectSettings.get_setting("debug/multiplayer/number_of_clients")
	var windowWidth : int = ProjectSettings.get_setting("debug/multiplayer/window_width")
	OS.execute(OS.get_executable_path(), ["listen", "--position", "50,10"], false)
	for i in range(clientCount):
		OS.execute(OS.get_executable_path(), ["join", "--position", str(50 + (i+1) * windowWidth) + ",10"], false)

func _exit_tree():
	remove_control_from_container(CONTAINER_TOOLBAR, panel)
	panel.free()
	pass

func _unhandled_input(event):	
	if event is InputEventKey:
		if event.pressed and event.scancode == KEY_F8:
			_button_pressed()

func _add_settings():
	ProjectSettings.set("debug/multiplayer/number_of_clients", 1)
	var property_info = {
		"name": "debug/multiplayer/number_of_clients",
		"type": TYPE_INT
	}
	ProjectSettings.add_property_info(property_info)
	ProjectSettings.set("debug/multiplayer/window_width", 1270)
	property_info = {
		"name": "debug/multiplayer/window_width",
		"type": TYPE_INT
	}
	ProjectSettings.add_property_info(property_info)

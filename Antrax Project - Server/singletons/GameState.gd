extends Node


var state: = {}


func _ready() -> void:
	set_physics_process(false)
	Network.connect("match_started", self, "_on_match_started")


func _physics_process(delta: float) -> void:
	rpc_unreliable("update", state)


func _on_match_started() -> void:
	set_physics_process(true)

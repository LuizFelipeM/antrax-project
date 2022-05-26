extends TextureProgress


var bar_cream: = preload("res://assets/2d/statusbar/barHorizontal_cream_200_13.png")
var bar_red: = preload("res://assets/2d/statusbar/barHorizontal_red_200_13.png")

onready var cancelationbar_3d: Cancelationbar3D
var timer: SceneTreeTimer


func _ready() -> void:
	yield(owner, "ready")
	cancelationbar_3d = get_parent().get_parent()
	timer = cancelationbar_3d.get_tree().create_timer(cancelationbar_3d.max_time)
	value = 0
	max_value = cancelationbar_3d.max_time


func _process(delta: float) -> void:
	if timer != null:
		_update_bar(timer.time_left)


func _update_bar(time_left: float) -> void:
	texture_progress = bar_cream
	if time_left > 0.85 * cancelationbar_3d.max_time:
		texture_progress = bar_red
	value = time_left


func cancel() -> void:
	value = 0
	max_value = 0

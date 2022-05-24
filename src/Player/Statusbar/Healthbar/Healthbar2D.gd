extends TextureProgress


var bar_green: = preload("res://assets/2d/statusbar/barHorizontal_green.png")
var bar_yellow: = preload("res://assets/2d/statusbar/barHorizontal_yellow.png")
var bar_red: = preload("res://assets/2d/statusbar/barHorizontal_red.png")

var healthbar_3d: Healthbar3D


func _ready() -> void:
	yield(owner, "ready")
	healthbar_3d = owner
	value = healthbar_3d.initial_health
	max_value = healthbar_3d.max_health


func update_bar(amount: int) -> void:
	texture_progress = bar_green
	if amount < 0.75 * healthbar_3d.max_health:
		texture_progress = bar_yellow
	if amount < 0.45 * healthbar_3d.max_health:
		texture_progress = bar_red
	value = amount

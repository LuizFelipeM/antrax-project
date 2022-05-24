tool
extends Sprite3D
class_name Healthbar3D


onready var viewport: = $Viewport
onready var bar: = $Viewport/Healthbar2D

var max_health: = 100
var initial_health: = 100


func _ready() -> void:
	texture = viewport.get_texture()


func update(value: int) -> void:
	bar.update_bar(value)

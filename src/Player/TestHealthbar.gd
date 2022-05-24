extends Sprite3D


onready var viewport: = $Viewport
onready var bar: = $Viewport/TextureProgress

export var max_health: = 100
export var initial_health: = 100


func _ready() -> void:
	texture = viewport.get_texture()


func update(value: int) -> void:
	bar.update_bar(value)

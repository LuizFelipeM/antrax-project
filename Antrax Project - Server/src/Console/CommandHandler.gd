extends Node
class_name CommandHandler


const commands: = {
	set_speed = [TYPE_REAL]
}


func set_speed(speed: float) -> String:
	return str("Speed set to = ", speed)

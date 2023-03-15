extends Node
class_name StatBuff


func execute(command: ExecuteStatBuffCommand) -> int:
	return command.new_value

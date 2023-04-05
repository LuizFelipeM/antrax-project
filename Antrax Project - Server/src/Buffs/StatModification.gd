extends Node
class_name StatModification


var stat: String
var value: float
var value_type: int
var duration: float

var timer: SceneTreeTimer
var target: Player


func _init(stat: int, value: float, value_type: int, duration: float, target: Player) -> void:
	self.stat = StatsHelper.enum_to_string(stat)
	self.value = value
	self.value_type = value_type
	self.duration = duration
	self.target = target
	self.target.buffs.add_stat_buff(self)
	self.target.buffs.add_child(self)
	self.timer = get_tree().create_timer(self.duration)
	self.timer.connect("timeout", self, "_on_duration_timer_timeout")


func get_calculated_value(stat_value: float) -> float:
	var calculated_value: float = stat_value
	match self.value_type:
		StatModificationValueType.PERCENTAGE:
			calculated_value *= self.value
		StatModificationValueType.ABSOLUTE:
			calculated_value += self.value
	return calculated_value


func _on_duration_timer_timeout() -> void:
	remove()


func remove() -> void:
	NodeHelper.safe_disconnect(timer, "timeout", self, "_on_duration_timer_timeout")
	if self.target != null:
		self.target.buffs.remove_stat_buff(self)
	NodeHelper.safe_queue_free(self)

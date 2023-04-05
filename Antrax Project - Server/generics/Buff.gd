extends Object
class_name Buff


var id: String
var name: String
var team: int
var stat: int
var value: int
var value_type: int
var duration: int
var type: int


func _init(id: String, buff_dictionary: Dictionary) -> void:
	self.id = id
	self.name = buff_dictionary.Name
	self.team = Teams[buff_dictionary.Team]
	self.stat = StatsHelper.NAMES[buff_dictionary.Stat]
	self.value = buff_dictionary.Value
	self.value_type = StatModificationValueType[buff_dictionary.ValueType]
	self.duration = buff_dictionary.Duration
	
	if not str(buff_dictionary.Type).empty():
		self.type = BuffType[buff_dictionary.Type]


func can_buff(caster: Player, target: Player) -> bool:
	match self.team:
		Teams.ALLY:
			return Teams.are_allies(caster, target)
		Teams.ENEMY:
			return Teams.are_enemies(caster, target)
		Teams.BOTH:
			return true
		_:
			return false


func execute(caster: Player, target: Player, mouse_coordinates: Vector3) -> bool:
	if not can_buff(caster, target): return false
	var instance: Node = Buffs.get_scene(self.name).instance()
	target.buffs.add_child(instance)
	var dto: = ExecuteBuffDto.new(self.id, caster, mouse_coordinates)
	instance.execute(dto)
	return true

extends Tile
class_name Stairs

var type: Globals.StairsType = Globals.StairsType.DOWN

func _init(_type: Globals.StairsType):
	super._init()
	self.type = _type

################################################################################
# Serialization
################################################################################

func load(data: Dictionary) -> void:
	super.load(data)
	
	self.type = Utils.string_to_stairs_type(data.get("type", "default"))


func serialize() -> Dictionary:
	var result: Dictionary = super.serialize()

	result["type"] = Utils.stairs_type_to_string(self.type)

	return result

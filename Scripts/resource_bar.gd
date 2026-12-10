extends TextureProgressBar
class_name ResourceBar

var cur_val = RichTextLabel
var max_val = RichTextLabel
var resource: RESOURCE

enum RESOURCE {
	HEALTH,
	MANA
}

func _ready() -> void:
	var container = get_child(0)
	cur_val = container.get_child(0)
	max_val = container.get_child(2)

##Sets the bar's type, names
func set_resource(type: String, current: int, maximum: int):
	match type:
		"Health":
			resource = RESOURCE.HEALTH
			cur_val.text = str(current)
			max_val.text = str(maximum)
			update(current, maximum)
		"Mana":
			resource = RESOURCE.MANA
			cur_val.text = str(current)
			max_val.text = str(maximum)
			update(current, maximum)
	pass

func update(current: int, maximum: int):
	var cur_float = float(current)
	var max_float = float(maximum)
	cur_val.text = str(current)
	self.value = (cur_float/max_float) * 100

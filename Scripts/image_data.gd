extends Resource
class_name ImageData

var unit_id: StringName
var sprite:= AnimatedSprite2D.new()
var icon:= Sprite2D.new()

@export var UNIT_SPRITES: Dictionary[String,String]
@export var UNIT_ICONS: Dictionary[String, String]

func load_image(unit_id: StringName):
	if UNIT_SPRITES.has(unit_id) && UNIT_ICONS.has(unit_id):
		var images
		sprite.sprite_frames = load(UNIT_SPRITES[unit_id])
		icon.texture = load(UNIT_ICONS[unit_id])
		images = [sprite, icon]
		return images
	if UNIT_SPRITES.has(unit_id) == false && UNIT_ICONS.has(unit_id):
		push_warning("Unit is missing a Sprite!")
	if UNIT_SPRITES.has(unit_id) && UNIT_ICONS.has(unit_id) == false:
		push_warning("Unit is missing a Icon!")
	if UNIT_SPRITES.has(unit_id) == false && UNIT_ICONS.has(unit_id) == false:
		push_warning("Unit is missing both textures!")

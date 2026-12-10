extends Resource
class_name Stats

@export var char_name: String
@export var unit_id: StringName
@export var is_player: bool
@export var current_job: JOB

##Holds the lists of skills the character has access to.
@export var basic_attack: CombatAction 
@export var guard: CombatAction
@export var skill_actions: Array[CombatAction]
@export var item_actions: Array[CombatAction]

@export var status_effects: Array[StatusEffect]

##Holds player attributes
@export var attributes = {
	"Str":0,
	"Vit":0,
	"Dex":0,
	"Int":0,
	"Wis":0,
	"Luk":0,
	"Health":0,
	"Max Health":0,
	"Mana":0,
	"Max Mana":0,
	"Phys Attack": 0,
	"Armor": 0,
	"Magi Attack": 0,
	"Warding": 0,
	}

@export var s_resists = {
	"Poison Resist": 0.0,
	"Bleed Resist": 0.0,
	"Stun Resist": 0.0,
	"Slow Resist": 0.0,
	"Armor Sunder Resist": 0.0,
	"Ward Sunder Resist": 0.0,
	"Silence Resist": 0.0,
	"Disarm": 0.0,
	"Paralisis Resist": 0.0,
	"Petrify Resist": 0.0,
	"Curse Resist": 0.0,
	"Burn Resist": 0.0,
	"Disease Resist": 0.0,
}

@export var e_resists = {
	"Physical Resist": 0,
	"Fire Resist": 0,
	"Water Resist": 0,
	"Wind Resist": 0,
	"Earth Resist": 0,
	"Lightning Resist": 0,
	"Nature Resist": 0,
	"Arcane Resist": 0,
	"Dark Resist": 0,
	"Holy Resist": 0,
}
##A dictionary that holds the equipment slots that a character may have an item equipped in.
@export var equipment = {
	"Head": null,
	"Body": null,
	"Hands": null,
	"Legs": null,
	"Main Hand": null,
	"Off Hand": null,
	"Accessory": null,
}

enum JOB {
	WARRIOR,
	MAGE,
	PRIEST,
	RANGER
}

func calc_stats() -> void:
	attributes["Max Health"] = attributes["Vit"] * 5
	attributes["Armor"] = round(attributes["Vit"]/2)
	attributes["Max Mana"] = attributes["Wis"] * 5
	attributes["Warding"] = round(attributes["Wis"]/2)
	attributes["Phys Attack"] = attributes["Str"]
	attributes["Magi Attack"] = attributes["Int"]

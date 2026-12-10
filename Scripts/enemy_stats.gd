extends Stats
class_name EnemyStats

@export var base_experience: int
@export var base_money: int
@export var rules: Array[AIRule]
@export var loot: Array[ItemData]

enum TACTICS{
	BASIC,
	CASTER,
	HEALER,
	BERSERK,
	TANK,
	ROGUE,
	SUMMONER,
	BOSS,
}

func calc_stats() -> void:
	attributes["Max Health"] = attributes["Vit"] * 5
	attributes["Health"] = attributes["Max Health"]
	attributes["Armor"] = round(attributes["Vit"]/2)
	attributes["Max Mana"] = attributes["Wis"] * 5
	attributes["Mana"] = attributes["Max Mana"]
	attributes["Warding"] = round(attributes["Wis"]/2)
	attributes["Phys Attack"] = attributes["Str"]
	attributes["Magi Attack"] = attributes["Int"]

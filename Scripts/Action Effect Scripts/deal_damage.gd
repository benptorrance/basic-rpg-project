class_name DealDamage extends TargetedEffect

@export var base_damage: int
@export var atk_stat: ATK_STAT
@export var def_stat: DEF_STAT
@export var act_type: ACT_TYPE
@export var dmg_type: DMG_TYPE

enum ATK_STAT {
	STR,
	VIT,
	DEX,
	INT,
	WIS,
	LUK,
	ARMOR,
	WARDING
}

enum DEF_STAT{
	ARMOR,
	WARDING,
	NONE,
}

enum ACT_TYPE{
	SKILL,
	ITEM,
	POISONED,
}

enum DMG_TYPE {
	PHYSICAL,
	FIRE,
	WATER,
	WIND,
	EARTH,
	LIGHTNING,
	NATURE,
	ARCANE,
	DARK,
	HOLY,
}

func _do(agent: Actor, targets: Array[Actor]):
	var defenses
	if targets == null:
		return
	for target in targets:
		var total_damage: int
		match act_type:
			ACT_TYPE.SKILL:
				match atk_stat:
					ATK_STAT.STR:
						total_damage = (agent.stats.attributes["Phys Attack"] + base_damage)
					ATK_STAT.INT:
						total_damage = (agent.stats.attributes["Magi Attack"] + base_damage)
			ACT_TYPE.ITEM:
				total_damage = base_damage
			ACT_TYPE.POISONED:
				total_damage = target.stats.attributes["Max Health"] * 0.1
				BattleLogManager.add_entry(target.stats.char_name + " is Poisoned!")
		match def_stat:
			"Armor":
				defenses = float(target.stats.attributes["Armor"])
				for mod in target.stat_modifiers:
					if mod.stat == DEF_STAT.ARMOR:
						if mod.is_flat == true:
							defenses += mod.flat * mod.intensity
						else:
							defenses += (target.stats.attributes["Armor"] * mod.percent) * mod.intensity
					else:
						pass
				total_damage -= defenses
				if total_damage < 0:
					total_damage = 0
			"Warding":
				defenses = target.stats.attributes["Warding"]
				for mod in target.stat_modifiers:
					if mod.stat == DEF_STAT.WARDING:
						if mod.is_flat:
							defenses += mod.flat * mod.intensity
						else:
							defenses += (target.stats.attributes["Warding"] * mod.percent) * mod.intensity
					else:
						pass
				total_damage -= defenses
				if total_damage < 0:
					total_damage = 0
			"None":
				pass
		target.take_damage(total_damage)
		BattleLogManager.add_entry(target.stats.char_name + " has taken " + str(total_damage) + " damage")
	return

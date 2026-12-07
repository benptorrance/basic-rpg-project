class_name EnemyActor extends Actor

#Create functions for the following:
	#Loot Generation after battle
	#Variable stat generation when the enemy is created for the battle

##Overwrites the inherited function to include the EnemyAI resource in the loading process
func load_stats(path: String) -> void:
	var temp = load(path)
	stats = temp.duplicate()
	is_player = false
	var HP = health_bar.get_child(0).get_children()
	HP[0].text = str(stats.attributes["Health"])
	HP[2].text = str(stats.attributes["Max Health"])
	health_bar.value = (float(stats.attributes["Max Health"]) / float(stats.attributes["Health"])) * 100

func begin_turn():
	self_modulate = Color(1.1,1.1,1.1,1)
	BattleLogManager.add_entry(stats.char_name + "'s turn has begun!")
	BattleLogManager.add_entry(stats.char_name + " has " + str(stats.attributes["Health"]) + " health")
	apply_and_update_effects()
	BattleLogManager.update_display()

func end_turn():
	self_modulate = Color(1,1,1,1)

func generate_loot():
	pass

func decision(actor: EnemyActor, allies: Array[EnemyActor], enemies: Array[Actor]):
	var action: CombatAction
	var targets: Array[Actor]
	var rule_met: AIRule
	
	for rule in stats.rules:
		if rule.condition_met(actor,allies,enemies):
			action = rule.action
			rule_met = rule
			break
	if action != null:
		var temp = rule_met._fetch_targets(actor,allies,enemies)
		targets = temp
	else:
		if randf() >= 0.5:
			action = stats.basic_attack
			targets.append(enemies[randi() % 4])
		else:
			action = stats.guard
			targets.append(self)
	actor.combat_action(action, targets)

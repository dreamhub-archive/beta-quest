mob/pc/verb/Help()
	usr << browse(file("help.html"), "window=Help")

mob/pc
	Stat()
		statpanel("Active")
		//Fast Stats
		stat("Current Hit Points: [src.current_hp] / [src.hp + constitution + constitution]")
		stat("Current Mana Points: [src.current_mp] / [src.mp + intelligence + intelligence]")
		stat("Current Action Points: [src.current_ap] / [src.ap + speed + speed]")
		stat("")
		stat("Level: [src.level_unspent] / [src.level_total]")
		stat("Experience: [src.exp_unspent] / [src.exp_total]")
		stat("Gold: [src.current_gp]")
		stat("Attack Type: [src.attack_type]")

		stat(" ")
		stat("Equipped Items")
		stat("Head: ",src.head)
		stat("Chest: ",src.chest)
		stat("Arms: ",src.arms)
		stat("Legs: ",src.legs)
		stat("Hands: ",src.hands)
		stat("Feet: ",src.feet)
		stat("Right Hand: ",src.R_hand)
		stat("Left Hand: ",src.L_hand)
		stat("Misc: ", src.misc_1)
		stat("Misc: ", src.misc_2)
		stat("Misc: ", src.misc_3)
		stat("Misc: ", src.misc_4)

		stat(" ")
		stat("Attributes")
		stat("Strength: [src.strength]")
		stat("Speed: [src.speed]")
		stat("Constitution: [src.constitution]")
		stat("Luck: [src.luck]")
		stat("Intelligence: [src.intelligence]")

		stat(" ")
		stat("Base Skills")
		stat("Melee Damage Bonus: [src.md + strength + strength]")
		stat("Melee Attack Bonus: [src.mab + strength + speed]")
		stat("Melee Evasion: [src.mad + strength + speed]")

		stat("Ranged Damage: [src.rd + speed + luck]")
		stat("Ranged Attack Bonus: [src.rab + speed + intelligence]")
		stat("Ranged Evasion: [src.rab + speed + constitution]")

		stat("Magic Damage: [src.mgd + intelligence + strength]")
		stat("Magic Accuracy Bonus: [src.mgab + intelligence + luck]")
		stat("Magic Evasion: [src.mgad + luck + constitution]")

		stat("Physical Damage Resistance: [src.pdr + constitution + strength]")
		stat("Magic Damage Resistance: [src.mgab + constitution + intelligence]")
		stat("Karma Modifier: [src.mgad + luck + luck]")

		stat("Action Points: [src.ap + speed + speed]")
		stat("Hit Points: [src.hp + constitution + constitution]")
		stat("Mana Points: [src.mp + intelligence + intelligence]")

		stat(" ")
		stat("Combat Skills")
		stat("Hand to Hand: [src.hth_skl]")
		stat("Bashing: [src.bsh_skl]")
		stat("Small Guns: [src.smg_skl]")
		stat("Big Guns: [src.bgg_skl]")
		stat("Piercing: [src.prc_skl]")
		stat("Slashing: [src.sla_skl]")
		stat("Throwing: [src.thw_skl]")

		stat(" ")
		stat("Magic Skills")
		stat("Fire Magic: [src.fire_skl]")
		stat("Wind Magic: [src.wind_skl]")
		stat("Dark Magic: [src.dark_skl]")
		stat("Light Magic: [src.whte_skl]")
		stat("Earth Magic: [src.erth_skl]")
		stat("Water Magic: [src.watr_skl]")

		stat(" ")
		stat("Specials:")
		//stat("Specials Not Implemented Yet.")
		stat(src.specials)

		stat(" ")
		stat("CPU: ", world.cpu)

		statpanel("Inventory")
		stat(contents)

		statpanel("Group")
		//Recalculate the meter values
		src.HAPmeters.HPM.num = (src.current_hp / (src.hp + src.constitution * 2)) * src.HAPmeters.HPM.width
		src.HAPmeters.APM.num = (src.current_ap / (src.ap + src.speed * 2)) * src.HAPmeters.APM.width
		src.HAPmeters.MPM.num = (src.current_mp / (src.mp + src.constitution * 2)) * src.HAPmeters.MPM.width

		//Do I have an enemy's health to update
		if(src.enemy != null)
			//update the target's meters
			src.enemy.HAPmeters.Update()
			//toggle between the two bars to remove flicker
			if(barToggle)
				//make an icon of the bar
				src.enemy_health_b = image(src.enemy:HAPmeters.HPM,src.enemy)
				//show the new one
				src << src.enemy_health_b
				//delete the old one
				del src.enemy_health
				//swap the toggle
				barToggle = 0
			else
				//make an icon of the bar
				src.enemy_health = image(src.enemy:HAPmeters.HPM,src.enemy)
				//show the new one
				src << src.enemy_health
				//delete the old one
				del src.enemy_health_b
				//swap the toggle
				barToggle = 1

		//Update the meters
		src.HAPmeters.Update()
		//No Names for meters
		src.HAPmeters.name = " "

		stat(" ", src)
		stat(" ", src.HAPmeters)
		stat(" ")

		for(var/mob/M in src.group)
			stat(" ", M)
			stat(" ", M.HAPmeters)
			stat(" ")
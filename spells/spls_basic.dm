obj
{
	proc
	{
		//Basic Wind Magic attack
		//Does AP damage
		Suffocate()
		{
			//Place on UI
			set category = "Combat"
			//Check for target
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 0

			//Face Target
			usr.dir = get_dir(usr,usr.enemy)

			//Calculate primary and secondary skill
			var
				prim = usr.wind_skl  //Main effect and duration
				scnd = usr.wind_skl  //Alt  effect, accuracy, and range

			///*
			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > round((scnd / 10) + 5))
				usr << "Your target is too far away."
				return 0
			//*/

			/*
			//Check for line of sight (use this or Dist check)
			if(usr.enemy in view())
				//NOTHING
			else
				usr << "You cannot see your target."
				return 0
			*/

			//Calculate mp cost (if needed)
			var
				mp_cost = 5	//Base Cost
			mp_cost += round(prim / 10)  //Plus a part of skill

			if(usr.current_mp < mp_cost)
				usr << "You don't have enough mana to cast that!"
				return 0

			//Calculate ap cost (if needed)
			var
				ap_cost = 5	//Base Cost
			ap_cost += round(scnd / 10)  //Plus a part of skill

			if(usr.current_ap < ap_cost)
				usr << "You don't have enough time to cast that!"
				return 0
			/*
			//Calculate hp cost (if needed)
			var
				hp_cost = 0	//Base Cost

			if(usr.current_hp < hp_cost)
				usr << "You don't have enough health to cast that!"
				return 0
			*/

			//Subtract ap/mp/hp as needed
			usr.APDrain(ap_cost)
			usr.MPDrain(mp_cost)
			//usr.HPDrain(hp_cost)

			//Calculate base to hit and base effect (default of damage)
			var
				qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mdamge = round((qMDmge * 0.4) + rand(qMDmge * 0.3) + (prim / 10))

			oview() << "[usr] cast suffocate on [usr.enemy]."

			//Remove the target's AP
			usr.enemy.APDrain(mdamge)
			usr.enemy << "[usr]'s suffocate costs you [mdamge] Action Points!"

			return 1
		}

		//Basic Water Magic attack
		//Does temporary HP damage but cannot kill
		Dehydrate()
		{
			//Place on UI
			set category = "Combat"
			//Check for target
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 0

			//Face Target
			usr.dir = get_dir(usr,usr.enemy)

			//Calculate primary and secondary skill
			var
				prim = usr.watr_skl  //Main effect and duration
				scnd = usr.watr_skl  //Alt  effect, accuracy, and range

			/*
			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > round((scnd / 5) + 2))
				usr << "Your target is too far away."
				return 0
			*/

			///*
			//Check for line of sight (use this or Dist check)
			if(usr.enemy in view())
				//NOTHING
			else
				usr << "You cannot see your target."
				return 0
			//*/

			//Calculate mp cost (if needed)
			var
				mp_cost = 5	//Base Cost
			mp_cost += round(prim / 10)  //Plus a part of skill

			if(usr.current_mp < mp_cost)
				usr << "You don't have enough mana to cast that!"
				return 0

			//Calculate ap cost (if needed)
			var
				ap_cost = 5	//Base Cost
			ap_cost += round(scnd / 10)  //Plus a part of skill

			if(usr.current_ap < ap_cost)
				usr << "You don't have enough time to cast that!"
				return 0
			/*
			//Calculate hp cost (if needed)
			var
				hp_cost = 0	//Base Cost

			if(usr.current_hp < hp_cost)
				usr << "You don't have enough health to cast that!"
				return 0
			*/

			//Subtract ap/mp/hp as needed
			usr.APDrain(ap_cost)
			usr.MPDrain(mp_cost)
			//usr.HPDrain(hp_cost)

			//Calculate base to hit and base effect (default of damage)
			var
				TTarget = usr.enemy
				qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mdamge = round((qMDmge * 0.6) + rand(qMDmge * 0.2) + (prim / 10))
				qMTHit = usr.mgab + usr.intelligence + usr.luck		//Magic to hit (stats)
				mtoht  = round((qMTHit * 0.6) + rand(qMTHit * 0.2) + (scnd / 10))

			oview() << "[usr] cast dehydrate on [usr.enemy]."

			spawn(1)
				//Remove the target's HP
				TTarget:HPDrain(mdamge)
				TTarget << "[usr]'s dehydrate spell does [mdamge] to your body!"
				//Wait for it
				sleep(mtoht)
				//Restore the target's HP
				TTarget:HPGain(mdamge)
				TTarget << "[usr]'s dehydrate spell had worn off!"

			return 1
		}

		//Basic Earth Magic Spell
		//Creates multiple rocks that do physical damage
		Rock_Shower()
		{
			//Place on UI
			set category = "Combat"
			//Check for target
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 0

			//Face Target
			usr.dir = get_dir(usr,usr.enemy)

			//Calculate primary and secondary skill
			var
				prim = usr.erth_skl  //Main effect and duration
				scnd = usr.erth_skl  //Alt  effect, accuracy, and range

			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > round((scnd / 5) + 2))
				usr << "Your target is too far away."
				return 0

			/*
			//Check for line of sight (use this or Dist check)
			if(usr.enemy in view())
				//NOTHING
			else
				usr << "You cannot see your target."
				return 0
			*/

			//Calculate mp cost (if needed)
			var
				mp_cost = 5	//Base Cost
			mp_cost += round(prim / 5)  //Plus a part of skill

			if(usr.current_mp < mp_cost)
				usr << "You don't have enough mana to cast that!"
				return 0

			//Calculate ap cost (if needed)
			var
				ap_cost = 5	//Base Cost
			ap_cost += round(scnd / 5)  //Plus a part of skill

			if(usr.current_ap < ap_cost)
				usr << "You don't have enough time to cast that!"
				return 0
			/*
			//Calculate hp cost (if needed)
			var
				hp_cost = 0	//Base Cost

			if(usr.current_hp < hp_cost)
				usr << "You don't have enough health to cast that!"
				return 0
			*/

			//Subtract ap/mp/hp as needed
			usr.APDrain(ap_cost)
			usr.MPDrain(mp_cost)
			//usr.HPDrain(hp_cost)

			var
				//qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mdamge = 0
				//qMTHit = usr.mgab + usr.intelligence + usr.luck		//Magic to hit (stats)
				mtoht  = 0

				qDamge = usr.mgab + usr.intelligence + usr.luck		//Physical damage (stats)
				damge  = round((qDamge * 0.3) + rand(qDamge * 0.3) + (prim / 10))
				qToHit = usr.mgd + usr.intelligence + usr.strength	//Physical to hit (stats)
				toht   = round((qToHit * 0.3) + rand(qToHit * 0.3) + (scnd / 10))


			//Calculate range
			var
				range  = 5 //Base Range
			range += round(scnd / 10)

			//Basic Settings
			var
				ikon   = 'at_magicmissle.dmi'
				flik   = 'em_hit.dmi'
				desr   = "rock shower"
				atk_type = "magic"

			flick("melee",usr)

			//Feedback text
			oview() << "[usr] casts a rock shower on [usr.enemy]"

			spawn(1)
				//Start firing rocks
				while (round((prim + 10) / 5) > 0)
					new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
					sleep(4)
					prim -= 5
			return 1
		}

		//Basic Dark Magic Spell
		//Takes health from the target and gives it to the caster
		//Has chance to backfire if used on a tougher oppenent
		Life_Drain()
		{
			//Place on UI
			set category = "Combat"
			//Check for target
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 0

			//Face Target
			usr.dir = get_dir(usr,usr.enemy)

			//Calculate primary and secondary skill
			var
				prim = usr.dark_skl  //Main effect and duration
				scnd = usr.dark_skl  //Alt  effect, accuracy, and range

			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > round((scnd / 5) + 2))
				usr << "Your target is too far away."
				return 0

			/*
			//Check for line of sight (use this or Dist check)
			if(usr.enemy in view())
				//NOTHING
			else
				usr << "You cannot see your target."
				return 0
			*/

			//Calculate mp cost (if needed)
			var
				mp_cost = 3	//Base Cost
			mp_cost += round(prim / 10)  //Plus a part of skill

			if(usr.current_mp < mp_cost)
				usr << "You don't have enough mana to cast that!"
				return 0

			//Calculate ap cost (if needed)
			var
				ap_cost = 3	//Base Cost
			ap_cost += round(scnd / 10)  //Plus a part of skill

			if(usr.current_ap < ap_cost)
				usr << "You don't have enough time to cast that!"
				return 0
			/*
			//Calculate hp cost (if needed)
			var
				hp_cost = 0	//Base Cost

			if(usr.current_hp < hp_cost)
				usr << "You don't have enough health to cast that!"
				return 0
			*/

			//Subtract ap/mp/hp as needed
			usr.APDrain(ap_cost)
			usr.MPDrain(mp_cost)
			//usr.HPDrain(hp_cost)

			//Calculate effect
			var
				//Casters Damage
				qMDmge = usr.mgd + usr.intelligence + usr.strength
				mdamge = round((qMDmge * 0.5) + rand(qMDmge * 0.5) + (prim / 5))
				//Target's resistance
				qMDrst = usr.enemy.intelligence + usr.enemy.constitution + usr.enemy.mgdr
				mdrst = round((qMDrst * 0.2) + rand(qMDrst * 0.8) + (usr.enemy.dark_skl / 5))
				//Final result (if attacking a more powerful foe, the drainer may become the draine)
				result = round((mdamge - mdrst) / 2)

			flick("melee",usr)
			oview() << "[usr] casts Life Draw on [usr.enemy]."

			//Did the attacker do more?
			if(result > -1)
				//Heal the attacker
				usr.current_hp += result
				//Take the target's HP
				usr.enemy.HPDrain(result)
				//Check for death
				usr.DeathCheck(usr.enemy)
				//Output text
				usr.enemy << "[usr] absorbes [result] health from you!"
				usr << "You absorbes [result] health from [usr.enemy]"
			else
				//The defender won
				//Heal the defender
				usr.enemy.current_hp += result
				//Take the attakers's HP
				usr.HPDrain(result)
				//Check for death
				usr.enemy.DeathCheck(usr)
				//Output text
				usr.enemy << "You absorbes [-1 * result] health from [usr.enemy]"
				usr << "[usr.enemy] absorbes [-1 * result] health from you!"

			return 1
		}

		//Basic Heal Spell
		//Restores hitpoints on the target mob
		//Currently you can heal NPCs with this, may change later
		Heal()
		{
			//Place on UI
			set category = "Combat"
			//Check for target
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 0

			//Face Target
			usr.dir = get_dir(usr,usr.enemy)

			//Calculate primary and secondary skill
			var
				prim = usr.whte_skl  //Main effect and duration
				scnd = usr.whte_skl  //Alt  effect, accuracy, and range

			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > round((scnd / 5) + 2))
				usr << "Your target is too far away."
				return 0

			/*
			//Check for line of sight (use this or Dist check)
			if(usr.enemy in view())
				//NOTHING
			else
				usr << "You cannot see your target."
				return 0
			*/

			//Calculate mp cost (if needed)
			var
				mp_cost = 3	//Base Cost
			mp_cost += round(prim / 10)  //Plus a part of skill

			if(usr.current_mp < mp_cost)
				usr << "You don't have enough mana to cast that!"
				return 0

			//Calculate ap cost (if needed)
			var
				ap_cost = 3	//Base Cost
			ap_cost += round(scnd / 10)  //Plus a part of skill

			if(usr.current_ap < ap_cost)
				usr << "You don't have enough time to cast that!"
				return 0
			/*
			//Calculate hp cost (if needed)
			var
				hp_cost = 0	//Base Cost

			if(usr.current_hp < hp_cost)
				usr << "You don't have enough health to cast that!"
			*/

			//Subtract ap/mp/hp as needed
			usr.APDrain(ap_cost)
			usr.MPDrain(mp_cost)
			//usr.HPDrain(hp_cost)

			//Calulate the heal ammount
			var
				qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mdamge = round((qMDmge * 0.3) + rand(qMDmge * 0.7) + (prim / 5))

			oview() << "[usr] heals the [usr.enemy]"
			usr.enemy.HPGain(mdamge)
			if(usr.enemy != usr)
				usr << "You heal [usr.enemy] for [mdamge] hit points."
				usr.enemy << "[usr] heals you for [mdamge] hit points."
			else
				usr << "You heal yourself for [mdamge] of hit points."

			return 1
		}

		//Basic Fire Spell
		//Fires one projectile that does magic damage
		Fire_Bolt()
		{
			//Place on UI
			set category = "Combat"
			//Check for target
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 0

			//Face Target
			usr.dir = get_dir(usr,usr.enemy)

			//Calculate primary and secondary skill
			var
				prim = usr.fire_skl  //Main effect and duration
				scnd = usr.fire_skl  //Alt  effect, accuracy, and range


			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > ((scnd / 10) + 5))
				usr << "Your target is too far away."
				return 0

			/*
			//Check for line of sight (use this or Dist check)
			if(usr.enemy in view())
				//NOTHING
			else
				usr << "You cannot see your target."
				return 0
			*/

			//Calculate mp cost (if needed)
			var
				mp_cost = 3	//Base Cost
			mp_cost += round(prim / 10)  //Plus a part of skill

			if(usr.current_mp < mp_cost)
				usr << "You don't have enough mana to cast that!"
				return 0

			//Calculate ap cost (if needed)
			var
				ap_cost = 3	//Base Cost
			ap_cost += round(scnd / 10)  //Plus a part of skill

			if(usr.current_ap < ap_cost)
				usr << "You don't have enough time to cast that!"
				return 0
			/*
			//Calculate hp cost (if needed)
			var
				hp_cost = 0	//Base Cost

			if(usr.current_hp < hp_cost)
				usr << "You don't have enough health to cast that!"
				return 0
			*/

			//Subtract ap/mp/hp as needed
			usr.APDrain(ap_cost)
			usr.MPDrain(mp_cost)
			//usr.HPDrain(hp_cost)

			//Calculate base to hit and base effect (default of damage)
			var
				qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mdamge = round((qMDmge * 0.2) + rand(qMDmge * 0.8) + (prim / 5))
				qMTHit = usr.mgab + usr.intelligence + usr.luck		//Magic to hit (stats)
				mtoht  = round((qMTHit * 0.2) + rand(qMTHit * 0.8) + (scnd / 5))

				//qToHit = usr.mab + usr.strength + usr.speed		//Physical to hit (stats)
				toht   = 0
				//qDamge = usr.md + usr.strength + usr.strength		//Physical damage (stats)
				damge  = 0


			//Calculate range
			var
				range  = 5 //Base Range
			range += round(scnd / 10)

			//Basic Settings
			var
				ikon   = 'at_fireball.dmi'							//Icon of the attack mob
				flik   = 'em_hit.dmi'								//Animation upon hit
				desr   = "Fire Bolt"								//Name of attack
				atk_type = "magic"									//Attack type

			//world << "Hey" //debug

			flick("melee",usr)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			oview() << "[usr] cast Fire Bolt at [usr.enemy]"
			usr << "You cast Fire Bolt at [usr.enemy]."

			return 1
		}
	}

	scrolls
		Scroll_of_Heal
		{
			wearable = "misc"
			value = 15
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Heal on it."

			fire_mod = 000 //fire magic mod
			erth_mod = 000 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = 000 //wind magic mod
			dark_mod = 000 //dark magic mod
			whte_mod = 001 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Heal
				RemoveVerbs()
					usr.verbs -= /obj/proc/Heal

		}

		Scroll_of_Life_Drain
		{
			wearable = "misc"
			value = 15
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Life Drain on it."

			fire_mod = 000 //fire magic mod
			erth_mod = 000 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = 000 //wind magic mod
			dark_mod = 001 //dark magic mod
			whte_mod = 000 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Life_Drain
				RemoveVerbs()
					usr.verbs -= /obj/proc/Life_Drain

		}

		Scroll_of_Fire_Bolt
		{
			wearable = "misc"
			value = 15
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Fire Bolt on it."

			fire_mod = 001 //fire magic mod
			erth_mod = 000 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = 000 //wind magic mod
			dark_mod = 000 //dark magic mod
			whte_mod = 000 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Fire_Bolt
				RemoveVerbs()
					usr.verbs -= /obj/proc/Fire_Bolt

		}

		Scroll_of_Suffocate
		{
			wearable = "misc"
			value = 15
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Suffocate on it."

			fire_mod = 000 //fire magic mod
			erth_mod = 000 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = 001 //wind magic mod
			dark_mod = 000 //dark magic mod
			whte_mod = 000 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Suffocate
				RemoveVerbs()
					usr.verbs -= /obj/proc/Suffocate

		}

		Scroll_of_Dehydrate
		{
			wearable = "misc"
			value = 15
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Dyhydrate on it."

			fire_mod = 000 //fire magic mod
			erth_mod = 000 //earth magic mod
			watr_mod = 001 //water magic mod
			wind_mod = 000 //wind magic mod
			dark_mod = 000 //dark magic mod
			whte_mod = 000 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Dehydrate
				RemoveVerbs()
					usr.verbs -= /obj/proc/Dehydrate

		}

		Scroll_of_Rock_Shower
		{
			wearable = "misc"
			value = 15
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Rock Shower on it."

			fire_mod = 000 //fire magic mod
			erth_mod = 001 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = 000 //wind magic mod
			dark_mod = 000 //dark magic mod
			whte_mod = 000 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Rock_Shower
				RemoveVerbs()
					usr.verbs -= /obj/proc/Rock_Shower

		}
}
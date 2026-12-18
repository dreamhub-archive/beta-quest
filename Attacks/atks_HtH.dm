/*
//SECONDARY SKILLS
md // melee damage (usr.strength + usr.strength)
mab // melee attack bonus (usr.strength + usr.speed)
mad // melee attack dodge (usr.strength + usr.luck)

rd // ranged damage (usr.speed + usr.luck)
rab // ranged attack bonus (usr.speed + usr.intelligence)
rad // ranged evasion bonus (usr.speed + usr.constitution)

mgd // magic damage (usr.intelligence + usr.strength)
mgab // magic accuracy bonus (usr.intelligence + usr.luck)
mgad // magic attack dodge (usr.luck + usr.constitution)

pdr // melee damage resistance (usr.strength + usr.constitution)
mgdr // magic damage resistance (usr.intelligence + usr.constitution)
km // karma modifier (usr.luck + usr.luck)

//COMBAT SKILLS
hth_skl //hand to hand skill
sla_skl //slashing skill
prc_skl //piercing skill
bsh_skl //bashing skill
thw_skl //throwing skill
smg_skl //small gun skill
bgg_skl //big gun skill

//MAGIC SKILLS
fire_skl //fire magic skill
erth_skl //earth magic skill
watr_skl //water magic skill
wind_skl //wind magic skill
dark_skl //dark magic skill
whte_skl //light magic skill
*/

obj
{
	proc
	{
		Punch()
		{
			//Place on UI
			set category = "Combat"

			//Check for target
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 1

			//Face Target
			usr.dir = get_dir(usr,usr.enemy)

			//Calculate primary and secondary skill
			//Only special attacks have differnt prim and scnd
			var
				prim = usr.hth_skl  //Main effect and duration
				scnd = usr.hth_skl  //Alt  effect, accuracy, and range

			//Calculate range
			var
				range  = 1 //Base Range
			range += round(scnd / 80)

			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > range)
				usr << "Your target is too far away."
				return 1

			//Check for line of sight (use this or Dist check)
			if(usr.enemy in view())
				//NOTHING
			else
				usr << "You cannot see your target."
				return 1

			//Calculate ap cost (if needed)
			var
				ap_cost = 2	//Base Cost
			ap_cost += round(scnd / 10)  //Plus a part of skill

			if(usr.current_ap < ap_cost)
				usr << "You don't have enough time to do that!"
				return 1

			/*
			//Calculate mp cost (if needed)
			var
				mp_cost = 3	//Base Cost
			mp_cost += round(prim / 10)  //Plus a part of skill

			if(usr.current_mp < mp_cost)
				usr << "You don't have enough mana to do that!"
				return 1

			//Calculate hp cost (if needed)
			var
				hp_cost = 0	//Base Cost

			if(usr.current_hp < hp_cost)
				usr << "You don't have enough health to do that!"
				return 1
			*/

			//Subtract ap/mp/hp as needed
			usr.APDrain(ap_cost)
			//usr.MPDrain(mp_cost)
			//usr.HPDrain(hp_cost)

			//Calculate base to hit and base effect (default of damage)
			var
				//qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mdamge = 0
				//qMTHit = usr.mgab + usr.intelligence + usr.luck		//Magic to hit (stats)
				mtoht  = 0

				qDamge = usr.md + usr.strength + usr.strength		//Physical damage (stats)
				damge  = round((qDamge * 0.2) + rand(qDamge * 0.8) + (prim / 3))
				qToHit = usr.mab + usr.strength + usr.speed		    //Physical to hit (stats)
				toht   = round((qToHit * 0.3) + rand(qToHit * 0.7) + (scnd / 3))

			//Basic Settings
			var
				ikon   = 'at_10000punches.dmi'						//Icon of the attack mob
				flik   = 'em_hit.dmi'								//Animation upon hit
				desr   = "Punch"									//Name of attack
				atk_type = "melee"									//Attack type


			//world << "Damage: [damge] ToHit: [toht]"//debug

			flick("melee",usr)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			oview() << "[usr] tries to Punch [usr.enemy]"
			usr << "You try to punch [usr.enemy]."
		}

		Kick()
		{
			//Place on UI
			set category = "Combat"
			//Check for target
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 1

			//Face Target
			usr.dir = get_dir(usr,usr.enemy)

			//Calculate primary and secondary skill
			//Only special attacks have differnt prim and scnd
			var
				prim = usr.hth_skl  //Main effect and duration
				scnd = usr.hth_skl  //Alt  effect, accuracy, and range

			//Calculate range
			var
				range  = 1 //Base Range
			range += round(scnd / 80)

			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > range)
				usr << "Your target is too far away."
				return 1

			//Check for line of sight (use this or Dist check)
			if(usr.enemy in view())
				//NOTHING
			else
				usr << "You cannot see your target."
				return 1

			//Calculate ap cost (if needed)
			var
				ap_cost = 5	//Base Cost
			ap_cost += round(scnd / 5)  //Plus a part of skill

			if(usr.current_ap < ap_cost)
				usr << "You don't have enough time to do that!"
				return 1

			/*
			//Calculate mp cost (if needed)
			var
				mp_cost = 3	//Base Cost
			mp_cost += round(prim / 10)  //Plus a part of skill

			if(usr.current_mp < mp_cost)
				usr << "You don't have enough mana to do that!"
				return 1

			//Calculate hp cost (if needed)
			var
				hp_cost = 0	//Base Cost

			if(usr.current_hp < hp_cost)
				usr << "You don't have enough health to do that!"
				return 1
			*/

			//Subtract ap/mp/hp as needed
			usr.APDrain(ap_cost)
			//usr.MPDrain(mp_cost)
			//usr.HPDrain(hp_cost)

			//Calculate base to hit and base effect (default of damage)
			var
				//qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mdamge = 0
				//qMTHit = usr.mgab + usr.intelligence + usr.luck		//Magic to hit (stats)
				mtoht  = 0

				qDamge = usr.md + usr.strength + usr.strength		//Physical damage (stats)
				damge  = round((qDamge * 0.5) + rand(qDamge * 0.5) + (prim / 3))
				qToHit = usr.mab + usr.strength + usr.speed		    //Physical to hit (stats)
				toht   = round((qToHit * 0.5) + rand(qToHit * 0.5) + (scnd / 3))

			//Basic Settings
			var
				ikon   = 'at_10000punches.dmi'						//Icon of the attack mob
				flik   = 'em_hit.dmi'								//Animation upon hit
				desr   = "Kick"										//Name of attack
				atk_type = "melee"									//Attack type

			flick("melee",usr)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			oview() << "[usr] tries to Kick [usr.enemy]"
			usr << "You try to Kick [usr.enemy]."
		}

		Karate_Chop()
		{
			//Place on UI
			set category = "Combat"
			//Check for target
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 1

			//Face Target
			usr.dir = get_dir(usr,usr.enemy)

			//Calculate primary and secondary skill
			//Only special attacks have differnt prim and scnd
			var
				prim = usr.hth_skl  //Main effect and duration
				scnd = usr.hth_skl  //Alt  effect, accuracy, and range

			//Calculate range
			var
				range  = 1 //Base Range
			range += round(scnd / 80)

			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > range)
				usr << "Your target is too far away."
				return 1

			//Check for line of sight (use this or Dist check)
			if(usr.enemy in view())
				//NOTHING
			else
				usr << "You cannot see your target."
				return 1

			//Calculate ap cost (if needed)
			var
				ap_cost = 5	//Base Cost
			ap_cost += round(scnd / 10)  //Plus a part of skill

			if(usr.current_ap < ap_cost)
				usr << "You don't have enough time to do that!"
				return 1

			/*
			//Calculate mp cost (if needed)
			var
				mp_cost = 3	//Base Cost
			mp_cost += round(prim / 10)  //Plus a part of skill

			if(usr.current_mp < mp_cost)
				usr << "You don't have enough mana to do that!"
				return 1

			//Calculate hp cost (if needed)
			var
				hp_cost = 0	//Base Cost

			if(usr.current_hp < hp_cost)
				usr << "You don't have enough health to do that!"
				return 1
			*/

			//Subtract ap/mp/hp as needed
			usr.APDrain(ap_cost)
			//usr.MPDrain(mp_cost)
			//usr.HPDrain(hp_cost)

			//Calculate base to hit and base effect (default of damage)
			var
				//qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mdamge = 0
				//qMTHit = usr.mgab + usr.intelligence + usr.luck		//Magic to hit (stats)
				mtoht  = 0

				qDamge = usr.md + usr.strength + usr.strength		//Physical damage (stats)
				damge  = round((qDamge * 0.3) + rand(qDamge * 0.7) + (prim / 3))
				qToHit = usr.mab + usr.strength + usr.speed		    //Physical to hit (stats)
				toht   = round((qToHit * 0.7) + rand(qToHit * 0.3) + (scnd / 3))

			//Basic Settings
			var
				ikon   = 'at_10000punches.dmi'						//Icon of the attack mob
				flik   = 'em_hit.dmi'								//Animation upon hit
				desr   = "Karate Chop"								//Name of attack
				atk_type = "melee"									//Attack type

			flick("melee",usr)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			oview() << "[usr] tries to Karate Chop [usr.enemy]"
			usr << "You try to Karate Chop [usr.enemy]."
		}

		Upper_Cut()
		{
			//Place on UI
			set category = "Combat"
			//Check for target
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 1

			//Face Target
			usr.dir = get_dir(usr,usr.enemy)

			//Calculate primary and secondary skill
			//Only special attacks have differnt prim and scnd
			var
				prim = usr.hth_skl  //Main effect and duration
				scnd = usr.hth_skl  //Alt  effect, accuracy, and range

			//Calculate range
			var
				range  = 1 //Base Range
			range += round(scnd / 80)

			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > range)
				usr << "Your target is too far away."
				return 1

			//Check for line of sight (use this or Dist check)
			if(usr.enemy in view())
				//NOTHING
			else
				usr << "You cannot see your target."
				return 1

			//Calculate ap cost (if needed)
			var
				ap_cost = 5	//Base Cost
			ap_cost += round(scnd / 10)  //Plus a part of skill

			if(usr.current_ap < ap_cost)
				usr << "You don't have enough time to do that!"
				return 1

			/*
			//Calculate mp cost (if needed)
			var
				mp_cost = 3	//Base Cost
			mp_cost += round(prim / 10)  //Plus a part of skill

			if(usr.current_mp < mp_cost)
				usr << "You don't have enough mana to do that!"
				return 1

			//Calculate hp cost (if needed)
			var
				hp_cost = 0	//Base Cost

			if(usr.current_hp < hp_cost)
				usr << "You don't have enough health to do that!"
				return 1
			*/

			//Subtract ap/mp/hp as needed
			usr.APDrain(ap_cost)
			//usr.MPDrain(mp_cost)
			//usr.HPDrain(hp_cost)

			//Calculate base to hit and base effect (default of damage)
			var
				//qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mdamge = 0
				//qMTHit = usr.mgab + usr.intelligence + usr.luck		//Magic to hit (stats)
				mtoht  = 0

				qDamge = usr.md + usr.strength + usr.strength		//Physical damage (stats)
				damge  = round((qDamge * 0.7) + rand(qDamge * 0.3) + (prim / 3))
				qToHit = usr.mab + usr.strength + usr.speed		    //Physical to hit (stats)
				toht   = round((qToHit * 0.3) + rand(qToHit * 0.7) + (scnd / 3))

			//Basic Settings
			var
				ikon   = 'at_10000punches.dmi'						//Icon of the attack mob
				flik   = 'em_hit.dmi'								//Animation upon hit
				desr   = "Upper Cut"								//Name of attack
				atk_type = "melee"									//Attack type

			flick("melee",usr)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			oview() << "[usr] tries to Upper Cut [usr.enemy]"
			usr << "You try to Upper Cut [usr.enemy]."
		}

		Punch_Juggle()
		{
			//Place on UI
			set category = "Combat"
			//Check for target
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 1

			//Face Target
			usr.dir = get_dir(usr,usr.enemy)

			//Calculate primary and secondary skill
			//Only special attacks have differnt prim and scnd
			var
				prim = usr.hth_skl  //Main effect and duration
				scnd = usr.hth_skl  //Alt  effect, accuracy, and range

			//Calculate range
			var
				range  = 1 //Base Range
			range += round(scnd / 80)

			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > range)
				usr << "Your target is too far away."
				return 1

			//Check for line of sight (use this or Dist check)
			if(usr.enemy in view())
				//NOTHING
			else
				usr << "You cannot see your target."
				return 1

			//Calculate ap cost (if needed)
			var
				ap_cost = 6	//Base Cost
			ap_cost += round(scnd / 10)  //Plus a part of skill

			if(usr.current_ap < ap_cost)
				usr << "You don't have enough time to do that!"
				return 1

			/*
			//Calculate mp cost (if needed)
			var
				mp_cost = 3	//Base Cost
			mp_cost += round(prim / 10)  //Plus a part of skill

			if(usr.current_mp < mp_cost)
				usr << "You don't have enough mana to do that!"
				return 1

			//Calculate hp cost (if needed)
			var
				hp_cost = 0	//Base Cost

			if(usr.current_hp < hp_cost)
				usr << "You don't have enough health to do that!"
				return 1
			*/

			//Subtract ap/mp/hp as needed
			usr.APDrain(ap_cost)
			//usr.MPDrain(mp_cost)
			//usr.HPDrain(hp_cost)

			//Calculate base to hit and base effect (default of damage)
			var
				//qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mdamge = 0
				//qMTHit = usr.mgab + usr.intelligence + usr.luck		//Magic to hit (stats)
				mtoht  = 0

				qDamge = usr.md + usr.strength + usr.strength		//Physical damage (stats)
				damge  = round((qDamge * 0.3) + rand(qDamge * 0.3) + (prim / 3))
				qToHit = usr.mab + usr.strength + usr.speed		    //Physical to hit (stats)
				toht   = round((qToHit * 0.6) + rand(qToHit * 0.3) + (scnd / 3))

			//Basic Settings
			var
				ikon   = 'at_10000punches.dmi'						//Icon of the attack mob
				flik   = 'em_hit.dmi'								//Animation upon hit
				desr   = "Punch Juggle"								//Name of attack
				atk_type = "melee"									//Attack type

			flick("melee",usr)

			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			sleep(4)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			sleep(4)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
		}

		Leg_Sweep()
		{
			//Place on UI
			set category = "Combat"
			//Check for target
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 1

			//Face Target
			usr.dir = get_dir(usr,usr.enemy)

			//Calculate primary and secondary skill
			//Only special attacks have differnt prim and scnd
			var
				prim = usr.hth_skl  //Main effect and duration
				scnd = usr.hth_skl  //Alt  effect, accuracy, and range

			//Calculate range
			var
				range  = 1 //Base Range
			range += round(scnd / 80)

			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > range)
				usr << "Your target is too far away."
				return 1

			//Check for line of sight (use this or Dist check)
			if(usr.enemy in view())
				//NOTHING
			else
				usr << "You cannot see your target."
				return 1

			//Calculate ap cost (if needed)
			var
				ap_cost = 7	//Base Cost
			ap_cost += round(scnd / 5)  //Plus a part of skill

			if(usr.current_ap < ap_cost)
				usr << "You don't have enough time to do that!"
				return 1

			/*
			//Calculate mp cost (if needed)
			var
				mp_cost = 3	//Base Cost
			mp_cost += round(prim / 10)  //Plus a part of skill

			if(usr.current_mp < mp_cost)
				usr << "You don't have enough mana to do that!"
				return 1

			//Calculate hp cost (if needed)
			var
				hp_cost = 0	//Base Cost

			if(usr.current_hp < hp_cost)
				usr << "You don't have enough health to do that!"
				return 1
			*/

			//Subtract ap/mp/hp as needed
			usr.APDrain(ap_cost)
			//usr.MPDrain(mp_cost)
			//usr.HPDrain(hp_cost)

			//Calculate base to hit and base effect (default of damage)
			var
				//qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mdamge = 0
				//qMTHit = usr.mgab + usr.intelligence + usr.luck		//Magic to hit (stats)
				mtoht  = 0

				qDamge = usr.md + usr.strength + usr.strength		//Physical damage (stats)
				damge  = round((qDamge * 0.5) + rand(qDamge * 0.2) + (prim / 3))
				qToHit = usr.mab + usr.strength + usr.speed		    //Physical to hit (stats)
				toht   = round((qToHit * 0.5) + rand(qToHit * 0.2) + (scnd / 3))

			//Basic Settings
			var
				ikon   = 'at_10000punches.dmi'						//Icon of the attack mob
				flik   = 'em_hit.dmi'								//Animation upon hit
				desr   = "Punch"									//Name of attack
				atk_type = "melee"									//Attack type

			flick("melee",usr)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			oview() << "[usr] tries to Leg Sweep [usr.enemy]"
			usr << "You try to Leg Sweep [usr.enemy]."

			usr.enemy << "[usr]'s Leg Sweep cause you to lose Action Points."
			usr.enemy.APDrain(round((damge / 5) + 1))
		}
	}
}
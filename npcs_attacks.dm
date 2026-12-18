//Future improvement would be to have monsters call attacks like PCs
//Not sure on how to do this currently

mob
{
	monster
	{
		proc
		{
			Bite()
			{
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

				//Calculate ap cost (if needed)
				var
					ap_cost = 5	//Base Cost
				ap_cost += round(scnd / 10)  //Plus a part of skill

				if(usr.current_ap < ap_cost)
					return 0  //Attack failed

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
					damge  = round((qDamge * 0.5) + rand(qDamge * 0.7) + (prim / 5))
					qToHit = usr.mab + usr.strength + usr.speed		    //Physical to hit (stats)
					toht   = round((qToHit * 0.8) + rand(qToHit * 0.2) + (scnd / 5))

				//Basic Settings
				var
					ikon   = 'at_10000punches.dmi'						//Icon of the attack mob
					flik   = 'em_hit.dmi'								//Animation upon hit
					desr   = "Slam"										//Name of attack
					atk_type = "melee"									//Attack type

				flick("melee",usr)

				oview() << "[usr] tries to Slam into [usr.enemy]."
				new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)

				return 1  //attack went off
			}

			Gore()
			{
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

				//Calculate ap cost (if needed)
				var
					ap_cost = 5	//Base Cost
				ap_cost += round(scnd / 10)  //Plus a part of skill

				if(usr.current_ap < ap_cost)
					return 0  //Attack failed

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
					damge  = round((qDamge * 0.4) + rand(qDamge * 0.6) + (prim / 5))
					qToHit = usr.mab + usr.strength + usr.speed		    //Physical to hit (stats)
					toht   = round((qToHit * 0.7) + rand(qToHit * 0.3) + (scnd / 5))

				//Basic Settings
				var
					ikon   = 'at_10000punches.dmi'						//Icon of the attack mob
					flik   = 'em_hit.dmi'								//Animation upon hit
					desr   = "Gore"										//Name of attack
					atk_type = "melee"									//Attack type

				flick("melee",usr)

				oview() << "[usr] tries to Gore [usr.enemy]."
				new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)

				return 1  //attack went off
			}

			Slam()
			{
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

				//Calculate ap cost (if needed)
				var
					ap_cost = 5	//Base Cost
				ap_cost += round(scnd / 10)  //Plus a part of skill

				if(usr.current_ap < ap_cost)
					return 0  //Attack failed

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
					damge  = round((qDamge * 0.5) + rand(qDamge * 0.5) + (prim / 5))
					qToHit = usr.mab + usr.strength + usr.speed		    //Physical to hit (stats)
					toht   = round((qToHit * 1.0) /*+ rand(qToHit * 0.0)*/ + (scnd / 5))

				//Basic Settings
				var
					ikon   = 'at_10000punches.dmi'						//Icon of the attack mob
					flik   = 'em_hit.dmi'								//Animation upon hit
					desr   = "Slam"										//Name of attack
					atk_type = "melee"									//Attack type

				flick("melee",usr)

				oview() << "[usr] tries to Slam into [usr.enemy]."
				new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)

				return 1  //attack went off
			}
		}
	}
}
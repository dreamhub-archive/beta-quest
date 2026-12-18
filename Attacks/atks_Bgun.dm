/*
//SECONDARY SKILLS
md // melee damage (usr.strenth + usr.strength)
mab // melee attack bonus (usr.strenth + usr.speed)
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
		//Weak Big Gun Attack
		Double_Tap()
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
				prim = usr.bgg_skl  //Main effect and duration
				scnd = usr.bgg_skl  //Alt  effect, accuracy, and range

			//Calculate range
			var
				range  = 5 //Base Range
			range += round(scnd / 15)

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

				qDamge = usr.rd + usr.speed + usr.luck		//Physical damage (stats)
				damge  = round((qDamge * 0.5) + rand(qDamge * 0.3) + (prim / 10))
				qToHit = usr.rab + usr.speed + usr.intelligence		    //Physical to hit (stats)
				toht   = round((qToHit * 0.5) + rand(qToHit * 0.3) + (scnd / 10))

			//Basic Settings
			var
				ikon   = 'at_bullet.dmi'							//Icon of the attack mob
				flik   = 'em_hit.dmi'								//Animation upon hit
				desr   = "melee"									//Name of attack
				atk_type = "ranged"									//Attack type

			flick("melee",usr)
			oview() << "[usr] fires a Double Tap from a [usr:R_hand] at [usr.enemy]."
			usr << "You fire a Double Tap from your [usr:R_hand] at [usr.enemy]."
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			sleep(5)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
		}

		//Medium Big Gun Attack
		//A ranged attack the fires three seperate bullets
		Three_Round_Burst()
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
				prim = usr.bgg_skl  //Main effect and duration
				scnd = usr.bgg_skl  //Alt  effect, accuracy, and range

			//Calculate range
			var
				range  = 3 //Base Range
			range += round(scnd / 20)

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

				qDamge = usr.rd + usr.speed + usr.luck		//Physical damage (stats)
				damge  = round((qDamge * 0.4) + rand(qDamge * 0.3) + (prim / 10))
				qToHit = usr.rab + usr.speed + usr.intelligence		    //Physical to hit (stats)
				toht   = round((qToHit * 0.4) + rand(qToHit * 0.3) + (scnd / 10))

			//Basic Settings
			var
				ikon   = 'at_bullet.dmi'							//Icon of the attack mob
				flik   = 'em_hit.dmi'								//Animation upon hit
				desr   = "Three Round Burst"						//Name of attack
				atk_type = "ranged"									//Attack type

			flick("melee",usr)

			//Multiple attack special effect
			oview() << "[usr] fires a Three Round Burst from a [usr:R_hand] at [usr.enemy]."
			usr << "You fire a Three Round Burst at from your [usr:R_hand] at [usr.enemy]."
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			sleep(4)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			sleep(4)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
		}

		//Strong Big Guns Attack
		//Keeps fireing till the user is out of action points
		Full_Auto()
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
				prim = usr.bgg_skl  //Main effect and duration
				scnd = usr.bgg_skl  //Alt  effect, accuracy, and range

			//Calculate range
			var
				range  = 4 //Base Range
			range += round(scnd / 20)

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

			oview() << "[usr] begins to fires a Full Auto from a [usr:R_hand]."
			usr << "You begin to fire a Full Auto from your [usr:R_hand]."

			//Calculate base to hit and base effect (default of damage)
			var
				//qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mdamge = 0
				//qMTHit = usr.mgab + usr.intelligence + usr.luck		//Magic to hit (stats)
				mtoht  = 0

				qDamge = usr.rd + usr.speed + usr.luck		//Physical damage (stats)
				damge  = round((qDamge * 0.3) + rand(qDamge * 0.2) + (prim / 15))
				qToHit = usr.rab + usr.speed + usr.intelligence		    //Physical to hit (stats)
				toht   = round((qToHit * 0.3) + rand(qToHit * 0.2) + (scnd / 15))

			//Basic Settings
			var
				ikon   = 'at_bullet.dmi'							//Icon of the attack mob
				flik   = 'em_hit.dmi'								//Animation upon hit
				desr   = "Full Auto"							//Name of attack
				atk_type = "ranged"									//Attack type

			flick("melee",usr)

			//Multiple attack special effect
			flick("melee",usr)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			while(usr.enemy != null)
				if(usr.APDrain(1))
					new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
					sleep(3)
			oview() << "[usr]'s Full Auto comes to an end."
			usr << "Your Full Auto comes to an end."
		}

		//Big Gun Special Attack
		//Ranged attack with physical and magical elements
		Explosive_Round()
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
				prim = usr.bgg_skl  //Main effect and duration
				scnd = usr.fire_skl  //Alt  effect, accuracy, and range

			//Calculate range
			var
				range  = 5 //Base Range
			range += round(scnd / 15)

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
			ap_cost += round(prim / 5)  //Plus a part of skill

			if(usr.current_ap < ap_cost)
				usr << "You don't have enough time to do that!"
				return 1


			//Calculate mp cost (if needed)
			var
				mp_cost = 3	//Base Cost
			mp_cost += round(scnd / 10)  //Plus a part of skill

			if(usr.current_mp < mp_cost)
				usr << "You don't have enough mana to do that!"
				return 1

			/*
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
				qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mdamge = round((qMDmge * 0.5) + rand(qMDmge * 0.5) + (scnd / 15))
				qMTHit = usr.mgab + usr.intelligence + usr.luck		//Magic to hit (stats)
				mtoht  = round((qMTHit * 0.5) + rand(qMTHit * 0.5) + (scnd / 15))

				qDamge = usr.rd + usr.speed + usr.luck		//Physical damage (stats)
				damge  = round((qDamge * 0.5) + rand(qDamge * 0.5) + (prim / 15))
				qToHit = usr.rab + usr.speed + usr.intelligence		    //Physical to hit (stats)
				toht   = round((qToHit * 0.5) + rand(qToHit * 0.5) + (prim / 15))

				Tdamage = round((mdamge + damge) / 4)
				Ttohit =  round((mtoht + toht) / 20)

			var/base_x = usr.enemy.x
			var/base_y = usr.enemy.y
			var/base_z = usr.enemy.z

			var/tIcon = 'at_explodeshort.dmi'

			var/message = "An Explosive Round from [usr]'s [usr:R_hand] hits you!"

			flick("melee",usr)
			usr << "You shoot an Explosive Round at [usr.enemy] from your [usr:R_hand]."

			spawn(1)
				var/turf/T
				T = locate(base_x,    base_y    ,base_z)
				if(T.density != 1)
					T.overlays += tIcon

					var/mob/M

					while(Ttohit > 1)
						for(M as mob in T.contents)
						{
							M.HPDrain(Tdamage)
							M << message
							usr.DeathCheck(M)
						}
						sleep(10)
						Ttohit--

					T.overlays -= tIcon

			if(Tdamage > 20)
				//If its big enough, spread the explosion with less damage
				var
					Sdamage = Tdamage - 20  //Slash Damage

				spawn(1)
					var/turf/T
					T = locate(base_x + 1,base_y    ,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(Ttohit > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(Sdamage)
								M << message
								usr.DeathCheck(M)
							}
							sleep(10)
							Ttohit--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x - 1,base_y    ,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(Ttohit > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(Sdamage)
								M << message
								usr.DeathCheck(M)
							}
							sleep(10)
							Ttohit--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x,    base_y + 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(Ttohit > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(Sdamage)
								M << message
								usr.DeathCheck(M)
							}
							sleep(10)
							Ttohit--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x,    base_y - 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(Ttohit > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(Sdamage)
								M << message
								usr.DeathCheck(M)
							}
							sleep(10)
							Ttohit--

						T.overlays -= tIcon
			if(Tdamage > 40)
				//If its big enough, spread the explosion with less damage
				var
					Sdamage = Tdamage - 40  //Slash Damage

				spawn(1)
					var/turf/T
					T = locate(base_x + 1,base_y + 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(Ttohit > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(Sdamage)
								M << message
								usr.DeathCheck(M)
							}
							sleep(10)
							Ttohit--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x - 1,base_y + 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(Ttohit > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(Sdamage)
								M << message
								usr.DeathCheck(M)
							}
							sleep(10)
							Ttohit--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x + 1,base_y - 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(Ttohit > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(Sdamage)
								M << message
								usr.DeathCheck(M)
							}
							sleep(10)
							Ttohit--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x - 1,base_y - 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(Ttohit > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(Sdamage)
								M << message
								usr.DeathCheck(M)
							}
							sleep(10)
							Ttohit--

						T.overlays -= tIcon
		}

		//Big Gun Special Attack
		Flachette_Round()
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
				prim = usr.smg_skl  //Main effect and duration
				scnd = usr.smg_skl  //Alt  effect, accuracy, and range

			//Calculate range
			var
				range  = 5 //Base Range
			range += round(scnd / 15)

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

				qDamge = usr.rd + usr.speed + usr.luck		//Physical damage (stats)
				damge  = round((qDamge * 0.5) + rand(qDamge * 0.1) + (prim / 10))
				qToHit = usr.rab + usr.speed + usr.intelligence		    //Physical to hit (stats)
				toht   = round((qToHit * 0.3) + rand(qToHit * 0.6) + (scnd / 10))

			//Basic Settings
			var
				ikon   = 'at_bullet.dmi'							//Icon of the attack mob
				flik   = 'em_hit.dmi'								//Animation upon hit
				desr   = "Flachette Round"								//Name of attack
				atk_type = "ranged"									//Attack type

			flick("melee",usr)

			//Stat Affecting Special Effect
			var
				TTarget = usr.enemy //usr.enemy could change before the sleep ends

			TTarget << "[usr]'s Flachette weakens your defense."
			TTarget:pdr -= round(damge / 10)
			TTarget:mgdr -= round(damge / 10)
			sleep(toht)
			TTarget << "You recover your defense."
			TTarget:pdr += round(damge / 10)
			TTarget:mgdr += round(damge / 10)

			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			oview() << "[usr.enemy] fires a Flachette Round from a [usr:R_hand]."
			usr << "You fire a Flachette Round from your [usr:R_hand] at [usr.enemy]."
		}
	}
}
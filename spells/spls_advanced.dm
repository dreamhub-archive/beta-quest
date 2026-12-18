obj
{
	proc
	{
		//Advanced Fire and Water spell
		//
		Shock_of_Steam()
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
				scnd = usr.watr_skl  //Alt  effect, accuracy, and range

			/*
			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > ((scnd / 5) + 3))
				usr << "Your target is too far away."
				return 0
			*/

			//Check for line of sight (use this or Dist check)
			if(usr.enemy in view())
				//NOTHING
			else
				usr << "You cannot see your target."
				return 0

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

			//Calculate base to hit and base effect (default of damage)
			var
				qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mdamge = round((qMDmge * 0.5) + rand(qMDmge * 0.0) + (prim / 10))
				qMTHit = usr.mgab + usr.intelligence + usr.luck		//Magic to hit (stats)
				mtoht  = round((qMTHit * 0.5) + rand(qMTHit * 0.0) + (scnd / 10))

				//qToHit = usr.mab + usr.strength + usr.speed		//Physical to hit (stats)
				toht   = 0
				//qDamge = usr.md + usr.strength + usr.strength		//Physical damage (stats)
				damge  = 0


			//Calculate range
			var
				range  = 7 //Base Range
			range += round(scnd / 10)

			//Basic Settings
			var
				ikon   = 'at_fireball.dmi'							//Icon of the attack mob
				flik   = 'em_hit.dmi'								//Animation upon hit
				desr   = "Shock Of Steam"							//Name of attack
				atk_type = "magic"									//Attack type

			flick("melee",usr)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			oview() << "[usr] cast Shock of Steam at [usr.enemy]"
			usr << "You cast Shock of Steam at [usr.enemy]."

			return 1
		}

		//Advanced Earth and Wind spell
		//Cheap and fast cast spell for close range
		Sand_Blast()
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
				scnd = usr.wind_skl  //Alt  effect, accuracy, and range

			/*
			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > ((scnd / 5) + 3))
				usr << "Your target is too far away."
				return 0
			*/

			//Check for line of sight (use this or Dist check)
			if(usr.enemy in view())
				//NOTHING
			else
				usr << "You cannot see your target."
				return 0

			//Calculate mp cost (if needed)
			var
				mp_cost = 1	//Base Cost
			mp_cost += round(prim / 10)  //Plus a part of skill

			if(usr.current_mp < mp_cost)
				usr << "You don't have enough mana to cast that!"
				return 0

			//Calculate ap cost (if needed)
			var
				ap_cost = 1	//Base Cost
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
				mdamge = round((qMDmge * 0.1) + rand(qMDmge * 0.1) + (prim / 10))
				qMTHit = usr.mgab + usr.intelligence + usr.luck		//Magic to hit (stats)
				mtoht  = round((qMTHit * 0.1) + rand(qMTHit * 0.1) + (scnd / 10))

				//qToHit = usr.mab + usr.strength + usr.speed		//Physical to hit (stats)
				toht   = 0
				//qDamge = usr.md + usr.strength + usr.strength		//Physical damage (stats)
				damge  = 0


			//Calculate range
			var
				range  = 3 //Base Range
			range += round(scnd / 10)

			//Basic Settings
			var
				ikon   = 'at_fireball.dmi'							//Icon of the attack mob
				flik   = 'em_hit.dmi'								//Animation upon hit
				desr   = "Sand Blast"								//Name of attack
				atk_type = "magic"									//Attack type

			flick("melee",usr)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			oview() << "[usr] cast Sand Blast at [usr.enemy]"
			usr << "You cast Sand Blast at [usr.enemy]."

			return 1
		}

		//Advanced Dark and Earth terrain magic
		//Creates a area of rended tiles

		Rend_Nature()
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
				prim = usr.dark_skl  //Main => Bonus, mtoht, and Penality
				scnd = usr.erth_skl  //Alt  => Penality negation and mtoht

			///*
			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > round((scnd / 10) + 1))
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

			//Calculate base to hit and base mdamge (default of damage)
			var
				qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mdamge  = round((qMDmge * 0.1) + rand(qMDmge * 0.1) + (prim / 20)) //Buff amount
				qMTHit = usr.mgab + usr.intelligence + usr.luck		//Use for mtoht
				mtoht  = round(((qMTHit * 10) + ((prim + scnd) * 5)) / 50)

			var/base_x = usr.enemy.x
			var/base_y = usr.enemy.y
			var/base_z = usr.enemy.z

			var/tIcon = 'tr_water_rend.dmi'

			var/message = "The soil drains your magic!"


			spawn(1)
				var/turf/T
				T = locate(base_x,    base_y    ,base_z)
				if(T.density != 1)
					T.overlays += tIcon

					var/mob/M

					while(mtoht > 1)
						for(M as mob in T.contents)
						{
							M.MPDrain(mdamge)
							M << message
							usr.DeathCheck(M)
						}
						sleep(50)
						mtoht--

					T.overlays -= tIcon

			if((prim + scnd) > 20)
				spawn(1)
					var/turf/T
					T = locate(base_x + 1,base_y    ,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.MPDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x - 1,base_y    ,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.MPDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x,    base_y + 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.MPDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x,    base_y - 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.MPDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
			if((prim + scnd) > 40)
				spawn(1)
					var/turf/T
					T = locate(base_x + 1,base_y + 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.MPDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x - 1,base_y + 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.MPDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x + 1,base_y - 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.MPDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x - 1,base_y - 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.MPDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
			if((prim + scnd) > 60)
				spawn(1)
					var/turf/T
					T = locate(base_x + 2,base_y    ,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.MPDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x - 2,base_y    ,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.MPDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x,    base_y + 2,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.MPDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x,    base_y - 2,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.MPDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon

			return 1
		}


		//Advanced Water and Earth terrain mdamge
		//Creates a area of quicksand tiles
		Quicksand()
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
				prim = usr.watr_skl  //Main => Bonus, mtoht, and Penality
				scnd = usr.erth_skl  //Alt  => Penality negation and mtoht

			///*
			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > round((scnd / 10) + 1))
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

			//Calculate base to hit and base mdamge (default of damage)
			var
				qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mdamge  = round((qMDmge * 0.1) + rand(qMDmge * 0.1) + (prim / 20)) //Buff amount
				qMTHit = usr.mgab + usr.intelligence + usr.luck		//Use for mtoht
				mtoht  = round(((qMTHit * 10) + ((prim + scnd) * 5)) / 50)

			var/base_x = usr.enemy.x
			var/base_y = usr.enemy.y
			var/base_z = usr.enemy.z

			var/tIcon = 'tr_water_quicksand.dmi'

			var/message = "You fight against the quicksand!"


			spawn(1)
				var/turf/T
				T = locate(base_x,    base_y    ,base_z)
				if(T.density != 1)
					T.overlays += tIcon

					var/mob/M

					while(mtoht > 1)
						for(M as mob in T.contents)
						{
							M.APDrain(mdamge)
							M << message
						}
						sleep(50)
						mtoht--

					T.overlays -= tIcon

			if((prim + scnd) > 20)
				spawn(1)
					var/turf/T
					T = locate(base_x + 1,base_y    ,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.APDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x - 1,base_y    ,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.APDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x,    base_y + 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.APDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x,    base_y - 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.APDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
			if((prim + scnd) > 40)
				spawn(1)
					var/turf/T
					T = locate(base_x + 1,base_y + 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.APDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x - 1,base_y + 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.APDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x + 1,base_y - 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.APDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x - 1,base_y - 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.APDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
			if((prim + scnd) > 60)
				spawn(1)
					var/turf/T
					T = locate(base_x + 2,base_y    ,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.APDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x - 2,base_y    ,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.APDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x,    base_y + 2,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.APDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x,    base_y - 2,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.APDrain(mdamge)
								M << message
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon

			return 1
		}


		//Advanced Fire and Earth terrain mdamge
		//Creates a area of lava tiles
		Lava_Field()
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
				prim = usr.fire_skl  //Main => Bonus, mtoht, and Penality
				scnd = usr.erth_skl  //Alt  => Penality negation and mtoht

			///*
			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > round((scnd / 10) + 1))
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

			//Calculate base to hit and base mdamge (default of damage)
			var
				qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mdamge  = round((qMDmge * 0.1) + rand(qMDmge * 0.1) + (prim / 20)) //Buff amount
				qMTHit = usr.mgab + usr.intelligence + usr.luck		//Use for mtoht
				mtoht  = round(((qMTHit * 10) + ((prim + scnd) * 5)) / 50)

			var/base_x = usr.enemy.x
			var/base_y = usr.enemy.y
			var/base_z = usr.enemy.z

			var/tIcon = 'tr_water_lava.dmi'

			var/message = "Lava Burns you!"


			spawn(1)
				var/turf/T
				T = locate(base_x,    base_y    ,base_z)
				if(T.density != 1)
					T.overlays += tIcon

					var/mob/M

					while(mtoht > 1)
						for(M as mob in T.contents)
						{
							M.HPDrain(mdamge)
							M << message
							usr.DeathCheck(M)
						}
						sleep(50)
						mtoht--

					T.overlays -= tIcon

			if((prim + scnd) > 20)
				spawn(1)
					var/turf/T
					T = locate(base_x + 1,base_y    ,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(mdamge)
								M << message
								usr.DeathCheck(M)
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x - 1,base_y    ,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(mdamge)
								M << message
								usr.DeathCheck(M)
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x,    base_y + 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(mdamge)
								M << message
								usr.DeathCheck(M)
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x,    base_y - 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(mdamge)
								M << message
								usr.DeathCheck(M)
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
			if((prim + scnd) > 40)
				spawn(1)
					var/turf/T
					T = locate(base_x + 1,base_y + 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(mdamge)
								M << message
								usr.DeathCheck(M)
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x - 1,base_y + 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(mdamge)
								M << message
								usr.DeathCheck(M)
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x + 1,base_y - 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(mdamge)
								M << message
								usr.DeathCheck(M)
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x - 1,base_y - 1,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(mdamge)
								M << message
								usr.DeathCheck(M)
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
			if((prim + scnd) > 60)
				spawn(1)
					var/turf/T
					T = locate(base_x + 2,base_y    ,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(mdamge)
								M << message
								usr.DeathCheck(M)
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x - 2,base_y    ,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(mdamge)
								M << message
								usr.DeathCheck(M)
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x,    base_y + 2,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(mdamge)
								M << message
								usr.DeathCheck(M)
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon
				spawn(1)
					var/turf/T
					T = locate(base_x,    base_y - 2,base_z)
					if(T.density != 1)
						T.overlays += tIcon

						var/mob/M

						while(mtoht > 1)
							for(M as mob in T.contents)
							{
								M.HPDrain(mdamge)
								M << message
								usr.DeathCheck(M)
							}
							sleep(50)
							mtoht--

						T.overlays -= tIcon

			return 1
		}


		//Advanced Water and Wind Magic attack
		//Hides the target behind a wall of mist
		Mist_of_Illusion()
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
				prim = usr.watr_skl  //Main => Bonus, mtoht, and Penality
				scnd = usr.wind_skl  //Alt  => Penality negation and mtoht

			///*
			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > round((scnd / 10) + 1))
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

			//Calculate base to hit and base mdamge (default of damage)
			var
				TTarget = usr.enemy  //Since this spell sleeps and the usr.enemy may change
				qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mBuff  = round((qMDmge * 0.2) + rand(qMDmge * 0.1) + (prim / 5)) //Buff amount
				mDBuff = mBuff - round((qMDmge * 0.1) + rand(qMDmge * 0.1) + (scnd / 5)) //Debuff amount
				qMTHit = usr.mgab + usr.intelligence + usr.luck		//Use for mtoht
				mtoht  = (qMTHit * 10) + ((prim + scnd) * 5)

			//Cannot allow the debuff part to result in a buff
			if(mDBuff < 0)
				mDBuff = 0

			spawn(1)
				oview() << "[usr] casts Mist of Illusion on [TTarget]"
				TTarget:mad  += mBuff  //Increase melee attack dodge
				TTarget:rad  += mBuff  //Increase ranged attack dodge
				TTarget:mgad -= mDBuff //Decrease magic attack dodge
				TTarget << "You are surounded by a thick mist!"
				sleep(mtoht)
				oview() << "You are no longer surounded by a thick mist."
				TTarget:mad  -= mBuff
				TTarget:rad  -= mBuff
				TTarget:mgad += mDBuff

			return 1
		}

		//Advanced Fire and Wind Magic attack
		//Increases ap and ap_regen
		Haste()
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
				prim = usr.fire_skl  //Main => Bonus, mtoht, and Penality
				scnd = usr.wind_skl  //Alt  => Penality negation and mtoht

			///*
			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > round((scnd / 10) + 1))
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

			//Calculate base to hit and base mdamge (default of damage)
			var
				TTarget = usr.enemy  //Since this spell sleeps and the usr.enemy may change
				qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mBuff  = round((qMDmge * 0.2) + rand(qMDmge * 0.1) + (prim / 5)) //Buff amount
				mDBuff = mBuff - round((qMDmge * 0.1) + rand(qMDmge * 0.1) + (scnd / 5)) //Debuff amount
				qMTHit = usr.mgab + usr.intelligence + usr.luck		//Use for mtoht
				mtoht  = (qMTHit * 10) + ((prim + scnd) * 5)

			//Cannot allow the debuff part to result in a buff
			if(mDBuff < 0)
				mDBuff = 0

			spawn(1)
				oview() << "[usr] casts Haste on [TTarget]"
				TTarget:ap_regen  += round(mBuff/5)  //Increase action point regeneration
				TTarget:ap        += mBuff  //Increase action points
				TTarget:mp_regen  -= round(mDBuff/5) //Decrease mana regen
				TTarget << "You begins to move faster!"
				sleep(mtoht)
				oview() << "You slows down."
				TTarget:ap_regen -= round(mBuff/5)
				TTarget:ap       -= mBuff
				TTarget:mp_regen += round(mDBuff/5)

			return 1
		}

		//Advanced LIght and Dark magic summon spell
		//Summons target player to casters location
		Summon_Soul_and_Body()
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
				prim = usr.dark_skl  //Main => Bonus, mtoht, and Penality
				scnd = usr.whte_skl  //Alt  => Penality negation and mtoht

			/*
			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > round((scnd / 10) + 1))
				usr << "Your target is too far away."
				return 0
			*/

			/*
			//Check for line of sight (use this or Dist check)
			if(usr.enemy in view())
				//NOTHING
			else
				usr << "You cannot see your target."
			*/

			//Calculate mp cost (if needed)
			var
				mp_cost = 20			//Base Cost
			mp_cost -= round(prim / 10)	//Plus a part of skill

			if(usr.current_mp < mp_cost)
				usr << "You don't have enough mana to cast that!"
				return 0

			//Calculate ap cost (if needed)
			var
				ap_cost = 20			//Base Cost
			ap_cost -= round(scnd / 10)	//Plus a part of skill

			if(usr.current_ap < ap_cost)
				usr << "You don't have enough time to cast that!"
				return 0

			//Calculate hp cost (if needed)
			var
				hp_cost = 20						//Base Cost
			hp_cost -= round((scnd + prim) / 20)	//Plus part of skill

			if(usr.current_hp < hp_cost)
				usr << "You don't have enough health to cast that!"
				return 0

			//Subtract ap/mp/hp as needed
			usr.APDrain(ap_cost)
			usr.MPDrain(mp_cost)
			usr.HPDrain(hp_cost)

			//Give target a prompt
			var/prompt_title = "[usr] wishs to summon you."
			var/help_text = "Do you wish to be summoned by [usr]?"
			var/default_value = "Yes"
			var/response = input(usr.enemy, help_text, prompt_title, default_value) in list("Yes", "No")

			if(response == "Yes")
			{
				usr << "[usr.enemy] accepted your summon."
				usr.enemy:Move(locate(usr))

				if(usr.safe == 0)
					if(usr.enemy:move_rate <= 0)
						usr.enemy:move_rate += 1
					usr.enemy:safe = 0

					del usr.enemy:enemy_marker
					del usr.enemy:enemy_health
					usr.enemy << "You no longer have a target."
					usr.enemy << "You have left a safe area."

				else
					usr.enemy << "You have entered a safe area."
					usr.enemy:safe = 1

					usr.enemy:enemy = null
					if(usr.enemy:move_rate > 0)
						usr.enemy:move_rate -= 1

					del usr.enemy:enemy_marker
					del usr.enemy:enemy_health
					usr.enemy << "You no longer have a target."
			}

			else
			{
				usr << "[usr.enemy] refused your summon."
			}

			return 1
		}


		//Advanced Wind and Dark magic buff
		//Increases Ranged and Magic dodge, but decreases Action points
		Dark_Whispers()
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
				prim = usr.dark_skl  //Main => Bonus, mtoht, and Penality
				scnd = usr.wind_skl  //Alt  => Penality negation and mtoht

			///*
			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > round((scnd / 10) + 1))
				usr << "Your target is too far away."
				return 0
			//*/

			/*
			//Check for line of sight (use this or Dist check)
			if(usr.enemy in view())
				//NOTHING
			else
				usr << "You cannot see your target."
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

			//Calculate base to hit and base mdamge (default of damage)
			var
				TTarget = usr.enemy  //Since this spell sleeps and the usr.enemy may change
				qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mBuff  = round((qMDmge * 0.2) + rand(qMDmge * 0.1) + (prim / 5)) //Buff amount
				mDBuff = mBuff - round((qMDmge * 0.1) + rand(qMDmge * 0.1) + (scnd / 5)) //Debuff amount
				qMTHit = usr.mgab + usr.intelligence + usr.luck		//Use for mtoht
				mtoht  = (qMTHit * 10) + ((prim + scnd) * 5)

			//Cannot allow the debuff part to result in a buff
			if(mDBuff < 0)
				mDBuff = 0

			spawn()
				oview() << "[usr] casts a Dark Wispers on [TTarget]"
				TTarget:mgd  += mBuff  //Increase magic damage
				TTarget:mgab += mBuff  //Increase magic attack dodge
				TTarget:hp   -= mDBuff //Decrease hit points
				TTarget:pdr  -= mDBuff //Decrease physical damage resist
				TTarget << "The Voices of the Dead fill your ears."
				sleep(mtoht)
				oview() << "The dark spirts surrounding [TTarget] have vanished."
				TTarget:mgd  -= mBuff
				TTarget:mgab -= mDBuff
				TTarget:hp   += mDBuff
				TTarget:pdr  += mDBuff

			return 1
		}

		//Advanced Fire and Dark Magic attack
		//Does MP damage over time.
		Brain_Boil()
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
				prim = usr.dark_skl  //Main => Damage
				scnd = usr.fire_skl  //Alt  => mtoht

			///*
			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > round((scnd / 10) + 2))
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

			//Calculate base to hit and base mdamge (default of damage)
			var
				TTarget = usr.enemy  //Since this spell sleeps and the usr.enemy may change
				qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mdamge = round((qMDmge * 0.1) + rand(qMDmge * 0.1) + (prim / 10))
				qMTHit = usr.mgab + usr.intelligence + usr.luck		//Use for mtoht
				mtoht  = ((qMTHit * 5) + (scnd * 5))

			oview() << "[usr] casts Brain Boil on [TTarget]."


			spawn(1)
				//Remove the target's HP
				TTarget:mp_regen -= mdamge
				TTarget << "Your brain begins to burn [mdamge]."
				//Wait for it
				sleep(mtoht)
				//Restore the target's HP
				TTarget:mp_regen += mdamge
				TTarget << "Your brain's temperature returns to normal."

			return 1
		}

		//Advanced Water and Light magic buff
		//Increases Ranged and Magic dodge, but decreases Action points
		Air_Buffer()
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
				prim = usr.wind_skl  //Main => Bonus, mtoht, and Penality
				scnd = usr.whte_skl  //Alt  => Penality negation and mtoht

			///*
			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > round((scnd / 10) + 1))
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

			//Calculate base to hit and base mdamge (default of damage)
			var
				TTarget = usr.enemy  //Since this spell sleeps and the usr.enemy may change
				qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mBuff  = round((qMDmge * 0.2) + rand(qMDmge * 0.1) + (prim / 5)) //Buff amount
				mDBuff = mBuff - round((qMDmge * 0.1) + rand(qMDmge * 0.1) + (scnd / 5)) //Debuff amount
				qMTHit = usr.mgab + usr.intelligence + usr.luck		//Use for mtoht
				mtoht  = (qMTHit * 10) + ((prim + scnd) * 5)

			//Cannot allow the debuff part to result in a buff
			if(mDBuff < 0)
				mDBuff = 0

			spawn(1)
				oview() << "[usr] casts a Air Buffer on [TTarget]"
				TTarget:rad  += mBuff  //Increase magic attack dodge
				TTarget:mgad += mBuff  //Increase magic attack dodge
				TTarget:ap   -= mDBuff //Decrease action points
				TTarget << "You are protected by a wall of wind."
				sleep(mtoht)
				oview() << "[TTarget]'s protective winds dissipate."
				TTarget:rad  -= mBuff
				TTarget:mgad -= mDBuff
				TTarget:ap   += mDBuff

			return 1
		}

		//Advanced Water and Light magic buff
		//Increases Magic Resists but lowers mana and melee accuracy
		Soul_Barrier()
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
				prim = usr.watr_skl  //Main => Bonus, mtoht, and Penality
				scnd = usr.whte_skl  //Alt  => Penality negation and mtoht

			///*
			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > round((scnd / 10) + 1))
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

			//Calculate base to hit and base mdamge (default of damage)
			var
				TTarget = usr.enemy  //Since this spell sleeps and the usr.enemy may change
				qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mBuff  = round((qMDmge * 0.2) + rand(qMDmge * 0.1) + (prim / 5)) //Buff amount
				mDBuff = mBuff - round((qMDmge * 0.1) + rand(qMDmge * 0.1) + (scnd / 5)) //Debuff amount
				qMTHit = usr.mgab + usr.intelligence + usr.luck		//Use for mtoht
				mtoht  = (qMTHit * 10) + ((prim + scnd) * 5)

			//Cannot allow the debuff part to result in a buff
			if(mDBuff < 0)
				mDBuff = 0

			spawn(1)
				oview() << "[usr] casts a Soul Barrier on [TTarget]"
				TTarget:mgdr += mBuff  //Increase magic damage resist
				TTarget:mab  -= mDBuff //Decrease melee accuracy
				TTarget:mp   -= mDBuff //Decrease mana
				TTarget << "You are protected by a transparent shield."
				sleep(mtoht)
				oview() << "[TTarget]'s invisable shield fades."
				TTarget:mgdr -= mBuff
				TTarget:mab  += mDBuff
				TTarget:mp   += mDBuff

			return 1
		}

		//Advanced Fire and Light magic buff
		//Increases Melee and Ranged damage but lowers magic resistance
		Temper_Weapon()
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
				prim = usr.fire_skl  //Main => Bonus, mtoht, and Penality
				scnd = usr.whte_skl  //Alt  => Penality negation and mtoht

			///*
			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > round((scnd / 10) + 1))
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

			//Calculate base to hit and base mdamge (default of damage)
			var
				TTarget = usr.enemy  //Since this spell sleeps and the usr.enemy may change
				qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mBuff  = round((qMDmge * 0.2) + rand(qMDmge * 0.1) + (prim / 5)) //Buff amount
				mDBuff = mBuff - round((qMDmge * 0.1) + rand(qMDmge * 0.1) + (scnd / 5)) //Debuff amount
				qMTHit = usr.mgab + usr.intelligence + usr.luck		//Use for mtoht
				mtoht  = (qMTHit * 10) + ((prim + scnd) * 5)

			//Cannot allow the debuff part to result in a buff
			if(mDBuff < 0)
				mDBuff = 0

			spawn(1)
				oview() << "[usr] casts a Temper Weapon on [TTarget]"
				TTarget:md  += mBuff  //Increase melee damage
				TTarget:rd  += mBuff  //Increase ranged damage
				TTarget:mgdr -= mDBuff //Decrease magical damage resist
				TTarget << "Your attacks are bulstered by fire."
				sleep(mtoht)
				oview() << "[TTarget]'s weapon returns to normal."
				TTarget:md  -= mBuff
				TTarget:rd  -= mBuff
				TTarget:mgdr += mDBuff
				TTarget << "Your attacks are bulstered by fire."

			return 1
		}

		//Advanced Earth and Light magic buff
		//Increases Physical Resists but lowers accuracy for ranged and magical attacks
		Stone_Skin()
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
				prim = usr.erth_skl  //Main => Bonus, mtoht, and Penality
				scnd = usr.whte_skl  //Alt  => Penality negation and mtoht

			///*
			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > round((scnd / 10) + 1))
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

			//Calculate base to hit and base mdamge (default of damage)
			var
				TTarget = usr.enemy  //Since this spell sleeps and the usr.enemy may change
				qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mBuff  = round((qMDmge * 0.2) + rand(qMDmge * 0.1) + (prim / 5)) //Buff amount
				mDBuff = mBuff - round((qMDmge * 0.1) + rand(qMDmge * 0.1) + (scnd / 5)) //Debuff amount
				qMTHit = usr.mgab + usr.intelligence + usr.luck		//Use for mtoht
				mtoht  = (qMTHit * 10) + ((prim + scnd) * 5)

			//Cannot allow the debuff part to result in a buff
			if(mDBuff < 0)
				mDBuff = 0

			spawn(1)
				oview() << "[usr] casts a Stone Skin on [TTarget]"
				TTarget:pdr  += mBuff  //Increase physical damage resist
				TTarget:rab  -= mDBuff //Decrease ranged attack bonus
				TTarget:mgab -= mDBuff //Decrease magical attack bouns
				TTarget << "Your skin hardens."
				sleep(mtoht)
				oview() << "[TTarget]'s skin returns to normal."
				TTarget:pdr  -= mBuff
				TTarget:rab  += mDBuff
				TTarget:mgab += mDBuff

			return 1
		}

		//Advanced Water and Dark Magic attack
		//Does HP damage over time.
		Poison_Blood()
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
				prim = usr.dark_skl  //Main => Damage
				scnd = usr.watr_skl  //Alt  => mtoht

			///*
			//Check for range (use this or LOS check)
			if(get_dist(usr,usr.enemy) > round((scnd / 10) + 2))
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

			//Calculate base to hit and base mdamge (default of damage)
			var
				TTarget = usr.enemy  //Since this spell sleeps and the usr.enemy may change
				qMDmge = usr.mgd + usr.intelligence + usr.strength	//Magic damage (stats)
				mdamge = round((qMDmge * 0.1) + rand(qMDmge * 0.1) + (prim / 10))
				qMTHit = usr.mgab + usr.intelligence + usr.luck		//Use for mtoht
				mtoht  = ((qMTHit * 2) + (scnd * 4))

			oview() << "[usr] casts Poison Blood on [TTarget]."

			spawn(1)
				//Remove the target's HP
				TTarget:hp_regen -= mdamge
				TTarget << "Poison lowers your Health Regeneration by [mdamge]."
				//Wait for it
				sleep(mtoht)
				//Restore the target's HP
				TTarget:hp_regen += mdamge
				TTarget << "The poison leaves your body."

			return 1
		}
	}
	scrolls
		Scroll_of_Temper_Weapon
		{
			wearable = "misc"
			value = 35
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Temper Weapon on it."

			fire_mod = 001 //fire magic mod
			erth_mod = 000 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = 000 //wind magic mod
			dark_mod = 000 //dark magic mod
			whte_mod = 001 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Temper_Weapon
				RemoveVerbs()
					usr.verbs -= /obj/proc/Temper_Weapon

		}

		Scroll_of_Soul_Barrier
		{
			wearable = "misc"
			value = 35
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Soul Barrier on it."

			fire_mod = 000 //fire magic mod
			erth_mod = 000 //earth magic mod
			watr_mod = 001 //water magic mod
			wind_mod = 000 //wind magic mod
			dark_mod = 000 //dark magic mod
			whte_mod = 001 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Soul_Barrier
				RemoveVerbs()
					usr.verbs -= /obj/proc/Soul_Barrier

		}

		Scroll_of_Air_Buffer
		{
			wearable = "misc"
			value = 35
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Air Buffer on it."

			fire_mod = 000 //fire magic mod
			erth_mod = 000 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = 001 //wind magic mod
			dark_mod = 000 //dark magic mod
			whte_mod = 001 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Air_Buffer
				RemoveVerbs()
					usr.verbs -= /obj/proc/Air_Buffer

		}

		Scroll_of_Stone_Skin
		{
			wearable = "misc"
			value = 35
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Stone Skin on it."

			fire_mod = 000 //fire magic mod
			erth_mod = 001 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = 000 //wind magic mod
			dark_mod = 000 //dark magic mod
			whte_mod = 001 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Stone_Skin
				RemoveVerbs()
					usr.verbs -= /obj/proc/Stone_Skin

		}

		Scroll_of_Brain_Boil
		{
			wearable = "misc"
			value = 35
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Brain Boil on it."

			fire_mod = 001 //fire magic mod
			erth_mod = 000 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = 000 //wind magic mod
			dark_mod = 001 //dark magic mod
			whte_mod = 000 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Brain_Boil
				RemoveVerbs()
					usr.verbs -= /obj/proc/Brain_Boil

		}

		Scroll_of_Dark_Whispers
		{
			wearable = "misc"
			value = 35
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Dark Wispers on it."

			fire_mod = 000 //fire magic mod
			erth_mod = 001 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = 000 //wind magic mod
			dark_mod = 000 //dark magic mod
			whte_mod = 001 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Dark_Whispers
				RemoveVerbs()
					usr.verbs -= /obj/proc/Dark_Whispers

		}

		Scroll_of_Poison_Blood
		{
			wearable = "misc"
			value = 35
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Poison Blood on it."

			fire_mod = 000 //fire magic mod
			erth_mod = 000 //earth magic mod
			watr_mod = 001 //water magic mod
			wind_mod = 000 //wind magic mod
			dark_mod = 001 //dark magic mod
			whte_mod = 000 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Poison_Blood
				RemoveVerbs()
					usr.verbs -= /obj/proc/Poison_Blood

		}

		Scroll_of_Summon_Soul_and_Body
		{
			wearable = "misc"
			value = 35
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Summon Soul and Body on it."

			fire_mod = 000 //fire magic mod
			erth_mod = 000 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = 000 //wind magic mod
			dark_mod = 001 //dark magic mod
			whte_mod = 001 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Summon_Soul_and_Body
				RemoveVerbs()
					usr.verbs -= /obj/proc/Summon_Soul_and_Body

		}

		Scroll_of_Rend_Nature
		{
			wearable = "misc"
			value = 35
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Rend Earth on it."

			fire_mod = 000 //fire magic mod
			erth_mod = 001 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = 000 //wind magic mod
			dark_mod = 001 //dark magic mod
			whte_mod = 000 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Rend_Nature
				RemoveVerbs()
					usr.verbs -= /obj/proc/Rend_Nature

		}

		Scroll_of_Haste
		{
			wearable = "misc"
			value = 35
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Haste on it."

			fire_mod = 001 //fire magic mod
			erth_mod = 000 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = 001 //wind magic mod
			dark_mod = 000 //dark magic mod
			whte_mod = 000 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Haste
				RemoveVerbs()
					usr.verbs -= /obj/proc/Haste

		}

		Scroll_of_Lava_Field
		{
			wearable = "misc"
			value = 35
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Lava Field on it."

			fire_mod = 001 //fire magic mod
			erth_mod = 001 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = 000 //wind magic mod
			dark_mod = 000 //dark magic mod
			whte_mod = 000 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Lava_Field
				RemoveVerbs()
					usr.verbs -= /obj/proc/Lava_Field

		}

		Scroll_of_Mist_of_Illusion
		{
			wearable = "misc"
			value = 35
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Mist of Illusion on it."

			fire_mod = 001 //fire magic mod
			erth_mod = 000 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = 001 //wind magic mod
			dark_mod = 000 //dark magic mod
			whte_mod = 000 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Mist_of_Illusion
				RemoveVerbs()
					usr.verbs -= /obj/proc/Mist_of_Illusion

		}

		Scroll_of_Quicksand
		{
			wearable = "misc"
			value = 35
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Quicksand on it."

			fire_mod = 001 //fire magic mod
			erth_mod = 000 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = 001 //wind magic mod
			dark_mod = 000 //dark magic mod
			whte_mod = 000 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Quicksand
				RemoveVerbs()
					usr.verbs -= /obj/proc/Quicksand

		}

		Scroll_of_Shock_of_Steam
		{
			wearable = "misc"
			value = 35
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Shock of Steam on it."

			fire_mod = 001 //fire magic mod
			erth_mod = 000 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = 001 //wind magic mod
			dark_mod = 000 //dark magic mod
			whte_mod = 000 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Shock_of_Steam
				RemoveVerbs()
					usr.verbs -= /obj/proc/Shock_of_Steam

		}

		Scroll_of_Sand_Blast
		{
			wearable = "misc"
			value = 35
			icon = 'ob_books.dmi'
			desc = "A scroll with the spell Sand Blast on it."

			fire_mod = 001 //fire magic mod
			erth_mod = 000 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = 001 //wind magic mod
			dark_mod = 000 //dark magic mod
			whte_mod = 000 //light magic mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Sand_Blast
				RemoveVerbs()
					usr.verbs -= /obj/proc/Sand_Blast

		}
}
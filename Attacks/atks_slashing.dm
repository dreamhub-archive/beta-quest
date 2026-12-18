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
		//Weak slashing Attack
		Slash()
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
				prim = usr.sla_skl  //Main effect and duration
				scnd = usr.sla_skl  //Alt  effect, accuracy, and range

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
				damge  = round((qDamge * 0.1) + rand(qDamge * 0.6) + (prim / 5))
				qToHit = usr.mab + usr.strength + usr.speed		    //Physical to hit (stats)
				toht   = round((qToHit * 0.7) + rand(qToHit * 0.4) + (scnd / 5))

			//Basic Settings
			var
				ikon   = 'at_sword.dmi'								//Icon of the attack mob
				flik   = 'em_hit.dmi'								//Animation upon hit
				desr   = "Slash"									//Name of attack
				atk_type = "melee"									//Attack type

			flick("melee",usr)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			oview() << "[usr] Slashs at [usr.enemy] with a [usr:R_hand]."
			usr << "You Slash at [usr.enemy] with your [usr:R_hand]."
		}

		//Medium slashing Attack
		Melee()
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
				prim = usr.sla_skl  //Main effect and duration
				scnd = usr.sla_skl  //Alt  effect, accuracy, and range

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
				damge  = round((qDamge * 0.6) + rand(qDamge * 0.3) + (prim / 10))
				qToHit = usr.mab + usr.strength + usr.speed		    //Physical to hit (stats)
				toht   = round((qToHit * 0.4) + rand(qToHit * 0.7) + (scnd / 10))

			//Basic Settings
			var
				ikon   = 'at_sword.dmi'								//Icon of the attack mob
				flik   = 'em_hit.dmi'								//Animation upon hit
				desr   = "melee"									//Name of attack
				atk_type = "physical"								//Attack type

			flick("melee",usr)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			oview() << "[usr] tries to Melee [usr.enemy] with a [usr:R_hand]."
			usr << "You tries to Melee [usr.enemy] with your [usr:R_hand]."
		}

		//Strong bashing Attack
		Cleave()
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
				prim = usr.sla_skl  //Main effect and duration
				scnd = usr.sla_skl  //Alt  effect, accuracy, and range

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
				damge  = round((qDamge * 0.9) + rand(qDamge * 0.0) + (prim / 5))
				qToHit = usr.mab + usr.strength + usr.speed		    //Physical to hit (stats)
				toht   = round((qToHit * 0.2) + rand(qToHit * 0.7) + (scnd / 5))

			//Basic Settings
			var
				ikon   = 'at_sword.dmi'								//Icon of the attack mob
				flik   = 'em_hit.dmi'								//Animation upon hit
				desr   = "Cleave"									//Name of attack
				atk_type = "melee"									//Attack type

			flick("melee",usr)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			oview() << "[usr] tries to Cleave [usr.enemy] in half using a [usr:R_hand]."
			usr << "You try to Cleave [usr.enemy] in half using your [usr:R_hand]."
		}

		//Special Sword attack to lower targets defense
		Feint()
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
				prim = usr.sla_skl  //Main effect and duration
				scnd = usr.sla_skl  //Alt  effect, accuracy, and range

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

			//Calculate base to hit and base damage
			var
				TTarget = usr.enemy  //Since this spell sleeps and the usr.enemy may change
				qDamge = usr.md + usr.strength + usr.strength		//Physical damage (stats)
				damge  = round((qDamge * 0.2) + rand(qDamge * 0.2) + (prim / 5))
				qToHit = usr.mab + usr.strength + usr.speed		    //Physical to hit (stats)
				tohit   = round((qToHit * 0.2) + rand(qToHit * 0.2) + (scnd / 5))

				//mDBuff = mBuff - round((MDamge * 0.1) + rand(MDamge * 0.1) + (scnd / 5)) //Debuff amount

			oview() << "[usr]'s Fient causes [TTarget] to be open for attack."
			TTarget:mad  -= damge  //Decrease melee attack dodge
			TTarget:rad  -= damge  //Decrease ranged attack dodge
			TTarget:mgad -= damge //Decrease magic attack dodge
			TTarget << "[usr]'s Fient causes you to be open for attack."
			sleep(tohit)
			oview() << "You are no longer fooled by [usr]'s Fient."
			TTarget:mad  += damge
			TTarget:rad  += damge
			TTarget:mgad += damge
		}

		//Special Sword attack to increase wielders defense
		Parry()
		{
			//Place on UI
			set category = "Combat"
			//Check for target

			/*  Commented out since this is a self only ability
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 1

			//Face Target
			//usr.dir = get_dir(usr,usr.enemy)
			*/
			//Calculate primary and secondary skill
			//Only special attacks have differnt prim and scnd
			var
				prim = usr.sla_skl  //Main effect and duration
				scnd = usr.sla_skl  //Alt  effect, accuracy, and range

			/*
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
			*/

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

			//Calculate base to hit and base damage
			var
				qDamge = usr.md + usr.strength + usr.strength		//Physical damage (stats)
				damge  = round((qDamge * 0.2) + rand(qDamge * 0.2) + (prim / 5))
				qToHit = usr.mab + usr.strength + usr.speed		    //Physical to hit (stats)
				tohit   = round((qToHit * 0.2) + rand(qToHit * 0.2) + (scnd / 5))

				//mDBuff = mBuff - round((MDamge * 0.1) + rand(MDamge * 0.1) + (scnd / 5)) //Debuff amount

			oview() << "[usr] begins to Parry."
			usr.mad  += damge  //Increase melee attack dodge
			usr.rad  += damge  //Increase ranged attack dodge
			usr.mgad += damge  //Increase magic attack dodge
			sleep(tohit)
			oview() << "[usr] stops Parrying."
			usr.mad  -= damge
			usr.rad  -= damge
			usr.mgad -= damge
		}
	}
}
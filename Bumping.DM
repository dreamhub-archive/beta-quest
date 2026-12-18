/*
SECONDARY SKILLS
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
*/

mob
	var/hitable = 1

turf
    var/hitable = 1

area
    var/hitable = 1

obj
	var/hitable = 1

mob
{
	proc
		//Takes a target as a variable
		//Allows people die from non bumping attacks
		DeathCheck(target)
			//Target was hit do animation
			flick("hit",target)

			//Is the target dead?
			if (target:current_hp < 0)
				//Animate death
				flick("death",target)
				//Was this a monster and is this the first time it died?
				if (!target:client && !target:dead)
					//make it dead
					target:dead = 1
					//Give experiance
					if (target:exp_unspent > 0)
						src:Award_EXP(target:exp_unspent)
				//Allow people to walk over the corpse
				target:density = 0
				spawn(25)
				//Was this a monster?
				if (!target:client)
					//Decrement it's spawner
					target:Death()
					//Remove its cold corpse
					del (target)
				else
					//move the palyer to the spawn spot
					sleep(10)
					target:loc = locate(34, 44, 1)
					sleep(10)
					//it was a pc, reset its density
					target:density = 1
					//Wait a half second for some code to catch up
					sleep(5)
					//Give them a HP
					target:current_hp = 20

					target << "You have entered a safe area."
					target:safe = 1

					del target:enemy_marker
					del target:enemy_health
					target:enemy = null
					if(target:move_rate > 0)
						target:move_rate -= 1
					target << "You no longer have a target."
			//since it didn't die, we should update its health bar
			if (!target:client)
				//Update their health bars for targeting
				target:HAPmeters.HPM.num = (target:current_hp / (target:hp + src.constitution * 2)) * target:HAPmeters.HPM.width
				target:HAPmeters.HPM.Update()

		//Only Attack Mobs can bump other mobs
		//When ever this happens bumped is run
		//  tohit    ==> Melee Attack score
		//  damage   ==> Melee Damage
		//  mtohit   ==> Magic Attack score
		//  mdamage  ==> Magic Damage
		//  atk_type ==> Type of atttack (ranged, melee, magic)
		//  missed   ==> Was this attack a miss?
		bumped(tohit, damage, mtohit, mdamage, flick, atk_type, desr)
			//world << "src: [src] usr: [usr] owner: [usr:owner] atk_type: [atk_type]"
			var
				missed = 1

			//Find out what kind of attack this is.
			//Start with melee
			if(atk_type == "melee")
			{
				//world << "  Melee"
				//Quickly grab the total for melee attack dodge
				var/total_mad = src.mad + src.strength + src.luck
				//Is there a physical element to this attack?
				if(tohit > 0)
					//Calculate the attack score for physical
					//  mas  ==> Melee attack score
					var/mas = (rand(tohit) + round(tohit/5) - rand(total_mad) - round(total_mad / 10))
					//If the physical element of the attack hits
					//  dmg ==> Damage amount, after checking resists
					//world << mas
					if(mas > 0)
						var/dmg = (round(mas / 5) + rand(damage) + round(damage/5) - rand(src.pdr + src.strength + src.constitution) - round((src.pdr + src.strength + src.constitution) / 10))
						//Does it do any damage?
						if (dmg > 0)
							src << "[usr:owner] [desr] you for [dmg] points of physical damage."
							usr:owner << "You [desr] [src] for [dmg] points of physical damage."
							HPDrain(dmg)
							missed = 0
						else
							src << "[usr:owner] [desr] you, but does no damage!"
							usr:owner << "You [desr] [src], but do no damage!"

				//Is there a magical element to this attack?
				if(mtohit > 0)
					//Calculate the attack score for magic
					//  mgas ==> Magic attack score
					var/mgas = (rand(mtohit) + round(mtohit/5) - rand(total_mad) - round(total_mad / 10))
					//If the magical element of the attack hits
					if (mgas > 0)
						var/mdmg = (round(mgas / 5) + rand(mdamage) + round(mdamage/5) - rand(src.mgdr + src.intelligence + src.constitution) - round((src.mgdr + src.intelligence + src.constitution) / 10))
						//Does it do any damage?
						if (mdmg > 0)
							src << "[usr:owner] [desr] you for [mdmg] magical damage!"
							usr:owner << "You [desr] [src] for [mdmg] magical damage!"
							HPDrain(mdmg)
							missed = 0
						else
							src << "[usr:owner] [desr] you, but does no damage!"
							usr:owner << "You [desr] [src], but do no damage!"
			}

			//Next is ranged attacks
			else if(atk_type == "ranged")
			{
				//world << "  Ranged"
				//Quickly grab the total for ranged attack dodge
				var/total_rad = src.rad + src.speed + src.constitution
				//Is there a physical element to this attack?
				if(tohit > 0)
					//Calculate the attack score for physical
					//  mas  ==> Melee attack score
					var/mas = (rand(tohit) + round(tohit/5) - rand(total_rad) - round(total_rad / 10))
					//If the physical element of the attack hits
					//  dmg ==> Damage amount, after checking resists
					if (mas > 0)
						var/dmg = (round(mas / 5) + rand(damage) + round(damage/5) - rand(src.pdr + src.strength + src.constitution) - round((src.pdr + src.strength + src.constitution) / 10))
						//Does it do any damage?
						if (dmg > 0)
							src << "[usr:owner] [desr] you for [dmg] points of physical damage."
							usr:owner << "You [desr] [src] for [dmg] points of physical damage."
							HPDrain(dmg)
							missed = 0
						else
							src << "[usr:owner] [desr] you, but does no damage!"
							usr:owner << "You [desr] [src], but do no damage!"

				//Is there a magical element to this attack?
				if(mtohit > 0)
					//Calculate the attack score for magic
					//  mgas ==> Magic attack score
					var/mgas = (rand(mtohit) + round(mtohit/5) - rand(total_rad) - round(total_rad / 10))
					//If the magical element of the attack hits
					if (mgas > 0)
						var/mdmg = (round(mgas / 5) + rand(mdamage) + round(mdamage/5) - rand(src.mgdr + src.intelligence + src.constitution) - round((src.mgdr + src.intelligence + src.constitution) / 10))
						//Does it do any damage?
						if (mdmg > 0)
							src << "[usr:owner] [desr] you for [mdmg] magical damage!"
							usr:owner << "You [desr] [src] for [mdmg] magical damage!"
							HPDrain(mdmg)
							missed = 0
						else
							src << "[usr:owner] [desr] you, but does no damage!"
							usr:owner << "You [desr] [src], but do no damage!"
			}

			//Finaly magical attacks
			else if (atk_type == "magic")
			{
				//world << "  Magic"
				//Quickly grab the total for ranged attack dodge
				var/total_mgad = src.mgad + src.luck + src.constitution
				//Is there a physical element to this attack?
				if(tohit > 0)
					//Calculate the attack score for physical
					//  mas  ==> Melee attack score
					var/mas = (rand(tohit) + round(tohit/5) - rand(total_mgad) - round(total_mgad / 10))
					//If the physical element of the attack hits
					//  dmg ==> Damage amount, after checking resists
					if (mas > 0)
						var/dmg = (round(mas / 5) + rand(damage) + round(damage/5) - rand(src.pdr + src.strength + src.constitution) - round((src.pdr + src.strength + src.constitution) / 10))
						//Does it do any damage?
						if (dmg > 0)
							src << "[usr:owner] [desr] you for [dmg] points of physical damage."
							usr:owner << "You [desr] [src] for [dmg] points of physical damage."
							HPDrain(dmg)
							missed = 0
						else
							src << "[usr:owner] [desr] you, but does no damage!"
							usr:owner << "You [desr] [src], but do no damage!"

				//Is there a magical element to this attack?
				if(mtohit > 0)
					//Calculate the attack score for magic
					//  mgas ==> Magic attack score
					var/mgas = (rand(mtohit) + round(mtohit/10) - rand(total_mgad) - round((total_mgad) / 10))
					//If the magical element of the attack hits
					if (mgas > 0)
						var/mdmg = (round(mgas / 5) + rand(mdamage) + round(mdamage/10) - rand(src.mgdr + src.intelligence + src.constitution) - round((src.mgdr + src.intelligence + src.constitution) / 10))
						//Does it do any damage?
						if (mdmg > 0)
							src << "[usr:owner] [desr] you for [mdmg] magical damage!"
							usr:owner << "You [desr] [src] for [mdmg] magical damage!"
							HPDrain(mdmg)
							missed = 0
						else
							src << "[usr:owner] [desr] you, but does no damage!"
							usr:owner << "You [desr] [src], but do no damage!"
			}

			//Did all the attacks miss?
			if (missed)
				//world << "   Miss"
				oview(10,src) << "[usr:owner]'s [desr] misses [src]!"
			//Since it didn't missed did it kill the target?
			else
				//world << "   Hit"
				oview(10,src) << "[usr:owner]'s [desr] hits [src]!"
				flick("hit",src)
				//src.overlays += flick
				//sleep(2)
				//src.overlays -= flick
				if (src.current_hp < 0)
					view() << "[usr:owner] [desr] [src]!"
					flick("death",src)
					if (!src:client && !src:dead)
						//make it dead
						src:dead = 1
						usr.exp_unspent += src.exp_unspent
						//invisibility = 50
					src.density = 0
					spawn(30)
					if (!src.client)
						src:Death()
						del (src)
					else
						sleep(10)
						src.loc = locate(34, 44, 1)
						sleep(10)
						src.current_hp = 20
						src.density = 1

						src << "You have entered a safe area."
						src:safe = 1

						del src:enemy_marker
						del src:enemy_health
						src:enemy = null
						if(src:move_rate > 0)
							src:move_rate -= 1
						src << "You no longer have a target."
				//since it didn't die, we should update its health bar
				if (!src.client)
					//Update their health bars for targeting
					src.HAPmeters.HPM.num = (src.current_hp / (src.hp + src.constitution * 2)) * src.HAPmeters.HPM.width
					src.HAPmeters.HPM.Update()

			//world << "    Done"

}
obj
{
	proc
	{
		Spirt_Tap()
		{
			set category = "Combat"
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 1

			usr.dir = get_dir(usr,usr.enemy)

			if(usr.current_ap < 5 || usr.current_mp < 2)
				if(usr.current_ap < 5)
					usr << "You don't have enough time to cast that!"
				else
					usr << "You lack the mana to do that!"
				return 1

			usr.APDrain(5)
			usr.MPDrain(2)

			var
				qMDmge = usr.mgd + usr.intelligence + usr.strength + usr.dark_skl
				qMDrst = usr.enemy.intelligence + usr.enemy.constitution + usr.enemy.mgdr
				result = rand(qMDmge / 5) - rand(qMDrst / 3)

			flick("melee",usr)
			oview() << "[usr] casts Spirit Tap on [usr.enemy]."

			if(result > usr.enemy.current_mp)
				result = usr.enemy.current_mp
			if(result < 0)
				result = 0

			usr.current_mp += result
			if(usr.current_mp > (usr.intelligence + usr.intelligence + usr.mp))
				usr.current_mp = usr.intelligence + usr.intelligence + usr.mp
			usr.enemy.current_mp -= result
			usr.enemy << "[usr] absorbes [result] mana from you!"
			usr << "You absorbe [result] mana from [usr.enemy]"
		}

		Stone_Strength()
		{
			set category = "Combat"
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 1

			usr.dir = get_dir(usr,usr.enemy)

			if(usr.current_ap < 5 || usr.current_mp < 5)
				if(usr.current_ap < 5)
					usr << "You don't have enough time to cast that!"
				else
					usr << "You lack the mana to do that!"
				return 1

			usr.APDrain(5)
			usr.MPDrain(5)

			var
				TTarget = usr.enemy
				SBonus = round((usr.intelligence + usr.strength + usr.mgd + usr.erth_skl) / 4)

			oview() << "[usr] casts a spell on [TTarget]"
			oview() << "[TTarget]'s muscles bulge!"
			TTarget:str += SBonus
			TTarget << "Your muscles bulge, adding [SBonus] to your Strength."
			sleep(250 + (SBonus * 4))
			oview() << "[TTarget]'s muscles returns to normal."
			TTarget:str -= SBonus
		}

		Ice_Bolt()
		{
			set category = "Combat"
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 1

			usr.dir = get_dir(usr,usr.enemy)

			if(usr.current_ap < 5 || usr.current_mp < 6)
				if(usr.current_ap < 3)
					usr << "You don't have enough time to cast that!"
				else
					usr << "You lack the mana to do that!"
				return 1

			usr.APDrain(3)
			usr.MPDrain(6)

			var
				qMTHit = usr.mgab + usr.intelligence + usr.luck + round(usr.watr_skl / 4)
				qMDmge = usr.mgd + usr.intelligence + usr.strength + round(usr.watr_skl / 3)
				toht   = 0
				damge  = 0
				mtoht  = rand(qMTHit) + round(qMTHit / 5)
				mdamge = rand(qMDmge) + round(qMDmge / 5)
				range  = (round(qMTHit / 10) + 1)
				ikon   = 'at_iceball.dmi'
				flik   = 'em_hit.dmi'
				desr   = "ice bold"
				atk_type = "magic"

			flick("melee",usr)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			usr << "You cast ice bolt at [usr.enemy]."
		}

		Frozen_Smash()
		{
			set category = "Combat"
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 1

			usr.dir = get_dir(usr,usr.enemy)

			if(usr.current_ap < 6 || usr.current_mp < 3)
				if(usr.current_ap < 6)
					usr << "You don't have enough time to cast that!"
				else
					usr << "You lack the mana to do that!"
				return 1

			usr.APDrain(6)
			usr.MPDrain(3)

			var
				qMTHit = usr.mgab + usr.intelligence + usr.luck + round(usr.watr_skl / 4)
				qMDmge = usr.mgd + usr.intelligence + usr.strength + round(usr.watr_skl / 3)

				qToHit = usr.mab + usr.strength + usr.speed + round(usr.bsh_skl / 5)
				qDamge = usr.md + usr.strength + usr.strength + round(usr.bsh_skl)

				toht   = rand(qToHit) + round(qToHit / 5)
				damge  = rand(qDamge) + round(qDamge / 5)

				mtoht  = rand(qMTHit / 2) + round(qMTHit / 10)
				mdamge = rand(qMDmge / 2) + round(qMDmge / 10)

				range  = (round((qMTHit + qToHit) / 80) + 1)
				ikon   = 'at_brownclub.dmi'
				flik   = 'em_hit.dmi'
				desr   = "frozen smash"
				atk_type = "melee"

			flick("melee",usr)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			usr << "You perform a frozen smash on [usr.enemy]."
		}

		Freeze()
		{
			set category = "Combat"
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 1

			usr.dir = get_dir(usr,usr.enemy)

			if(usr.current_ap < 7 || usr.current_mp < 5)
				if(usr.current_ap < 7)
					usr << "You don't have enough time to cast that!"
				else
					usr << "You lack the mana to do that!"
				return 1

			usr.APDrain(7)
			usr.MPDrain(5)

			var
				TTarget = usr.enemy
				SBonus = round((usr.intelligence + usr.strength + usr.mgd + usr.whte_skl) / 12)

			oview() << "[usr] casts a spell on [TTarget]"
			oview() << "[TTarget] slows down!"
			TTarget:ap_regen -= SBonus
			TTarget << "A blue aura subtracts [SBonus] from your Action Point Regeneration."
			sleep(450 * (SBonus * 6))
			oview() << "[TTarget]'s speed returns to normal."
			TTarget:ap_regen += SBonus
		}

		Air_Blade()
		{
			set category = "Combat"
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 1

			usr.dir = get_dir(usr,usr.enemy)

			if(usr.current_ap < 5 || usr.current_mp < 6)
				if(usr.current_ap < 3)
					usr << "You don't have enough time to cast that!"
				else
					usr << "You lack the mana to do that!"
				return 1

			usr.APDrain(4)
			usr.MPDrain(5)

			var
				qMTHit = usr.mgab + usr.intelligence + usr.luck + usr.wind_skl
				qMDmge = usr.mgd + usr.intelligence + usr.strength + round(usr.wind_skl / 5)
				toht   = 0
				damge  = 0
				mtoht  = rand(qMTHit) + qMTHit
				mdamge = rand(qMDmge) + round(qMDmge / 5)
				range  = (round(qMTHit / 10) + 1)
				ikon   = 'at_magicmissle.dmi'
				flik   = 'em_hit.dmi'
				desr   = "wind blade"
				atk_type = "magic"

			flick("melee",usr)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			usr << "You cast wind blade at [usr.enemy]."
		}

		Gust()
		{
			set category = "Combat"
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 1

			usr.dir = get_dir(usr,usr.enemy)

			if(usr.current_ap < 10 || usr.current_mp < 10)
				if(usr.current_ap < 10)
					usr << "You don't have enough time to cast that!"
				else
					usr << "You lack the mana to do that!"
				return 1

			usr.APDrain(10)
			usr.MPDrain(10)

			var
				qToHit = usr.mab + usr.strength + usr.speed + round(usr.thw_skl / 5)
				qDamge = usr.md + usr.strength + usr.strength + round(usr.thw_skl / 5)
				qMTHit = usr.mgab + usr.intelligence + usr.luck + round(usr.erth_skl / 5)
				qMDmge = usr.mgd + usr.intelligence + usr.strength + round(usr.erth_skl / 5)
				toht   = rand(qToHit) + round(qToHit / 3)
				damge  = rand(qDamge) + round(qDamge / 3)
				mtoht  = rand(qMTHit) + round(qMTHit / 3)
				mdamge = rand(qMDmge) + round(qMDmge / 3)
				range  = (round((qToHit + qMTHit) / 20) + 1)
				ikon   = 'at_magicmissle.dmi'
				flik   = 'em_hit.dmi'
				desr   = "gust"
				atk_type = "magic"

			flick("melee",usr)
			oview() << "[usr] casts a spell on [usr.enemy]"
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
		}

		Soft_Light()
		{
			set category = "Combat"

			if(usr.current_ap < 2 || usr.current_mp < 2)
				if(usr.current_ap < 2)
					usr << "You don't have enough time to cast that!"
				else
					usr << "You lack the mana to do that!"
				return 1

			usr.APDrain(2)
			usr.MPDrain(2)

			var
				total = usr.mgab + usr.intelligence + usr.intelligence + usr.fire_skl

			oview() << "[usr] casts Soft Light!"
			usr.luminosity += 2
			sleep(total * 5)
			usr.luminosity -= 2
			oview() << "[usr]'s Soft Light Fades!"
		}



		Fireball()
		{
			set category = "Combat"
			if(usr.enemy == null)
				usr << "You don't have a target."
				return 1

			usr.dir = get_dir(usr,usr.enemy)

			if(usr.current_ap < 5 || usr.current_mp < 6)
				if(usr.current_ap < 3)
					usr << "You don't have enough time to cast that!"
				else
					usr << "You lack the mana to do that!"
				return 1

			usr.APDrain(5)
			usr.MPDrain(6)

			var
				qMTHit = usr.mgab + usr.intelligence + usr.luck + round(usr.fire_skl / 2)
				qMDmge = usr.mgd + usr.intelligence + usr.strength + round(usr.fire_skl / 2)
				toht   = 0
				damge  = 0
				mtoht  = rand(qMTHit) + round(qMTHit / 2)
				mdamge = rand(qMDmge) + round(qMDmge / 2)
				range  = (round(qMTHit / 10) + 1)
				ikon   = 'at_fireball.dmi'
				flik   = 'em_hit.dmi'
				desr   = "fireball"
				atk_type = "magic"

			flick("melee",usr)
			new/mob/npc/attack/default(usr, usr.enemy, toht, damge, mtoht, mdamge, range, ikon, flik, desr, atk_type)
			usr << "You cast fireball at [usr.enemy]."
		}

		Fire_Beacon()
		{
			set category = "Combat"

			if(usr.current_ap < 5 || usr.current_mp < 5)
				if(usr.current_ap < 5)
					usr << "You don't have enough time to cast that!"
				else
					usr << "You lack the mana to do that!"
				return 1

			usr.APDrain(5)
			usr.MPDrain(5)

			oview() << "[usr] casts Fire Beacon on [usr.enemy]!"
			var
				DBonus = round((usr.intelligence + usr.strength + usr.fire_skl) / 5)
				TTargt = usr.enemy
			oview() << "[TTargt] starts glowing red!"
			usr.mad  -= DBonus
			TTargt << "Your Melee Evasion decreased by <font color=red>[DBonus]</font>."
			usr.rad  -= round(DBonus / 2)
			TTargt << "Your Ranged Evasion decreased by <font color=red>[round(DBonus / 2)]</font>."
			usr.mgad -= round(DBonus / 3)
			TTargt << "Your Magic Evasion decreased by <font color=red>[round(DBonus / 3)]</font>."
			sleep(100 + (DBonus * 5))
			oview() << "[TTargt] stops glowing red."
			usr.mad  += DBonus
			TTargt << "Your Melee Evasion increased by <font color=green>[DBonus]</font>."
			usr.rad  += round(DBonus / 2)
			TTargt << "Your Ranged Evasion increased by <font color=green>[round(DBonus / 2)]</font>."
			usr.mgad += round(DBonus / 3)
			TTargt << "Your Magic Evasion increased by <font color=green>[round(DBonus / 3)]</font>."
		}
	}
}
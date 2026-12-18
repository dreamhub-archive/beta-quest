obj
{
	proc

	gear
	{
		Wooden_Torch
			wearable = "L_hand"
			value = 2
			attack_type = "Gear"
			icon = 'ob_pills.dmi'
			desc = "A wooden torch to illuminate the darkness."

			md_mod   = 000 // melee damage
			mab_mod  = 003 // melee attack bonus
			mad_mod  = 003 // melee attack dodge
			rd_mod   = 000 // Ranged Damage Bonus
			rab_mod  = 000 // Ranged attack bonus
			rad_mod  = -3  // Ranged attack dodge
			mgd_mod  = 000 // Magic Damage
			mgab_mod = 000 // Magic attack bonus
			mgad_mod = 000 // Magic attack dodge
			pdr_mod  = 000 // melee damage resistance
			mgdr_mod = 000 // magic damage resistance

			km_mod = 000 // karma modifier
			ap_mod = 000 // action points
			hp_mod = 000 // hit points
			mp_mod = 000 // mana points

			hth_mod = 000 //hand to hand mod
			sla_mod = 000 //slashing mod
			prc_mod = 000 //piercing mod
			bsh_mod = 000 //bashing mod
			thw_mod = 000 //throwing mod
			smg_mod = 000 //small gun mod
			bgg_mod = 000 //big gun mod

			fire_mod = 001 //fire magic mod
			erth_mod = 000 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = 000 //wind magic mod
			dark_mod = 000 //dark magic mod
			whte_mod = 000 //light magic mod

			ap_regen_mod = 000 //Action point regeneration mod
			hp_regen_mod = 000 //healtn point regeneration mod
			mp_regen_mod = 000 //magic point regeneration mod

			strength_mod     = 000 //strength mod
			speed_mod        = 000 //speed mod
			constitution_mod = 000 //constitution mod
			intelligence_mod = 000 //intelligence mod
			luck_mod         = 000 //luck mod

			proc
				AddVerbs()  //not really adding verbs...shhh...
					usr.luminosity += 3
				RemoveVerbs()  //not really removing verbs...shhh...
					usr.luminosity -= 3

		Minor_Heal_Potion
			wearable = null
			attack_type = "Disposable"
			value = 15
			icon = 'ob_pills.dmi'  //Need green potion art
			desc = "A minor healing potion."

			verb
				Drink_Minor_Heal_Potion()
					if(usr.APDrain(2))
						usr.HPGain(5 + rand(5))
						oview() << "[usr] drinks a potion."
						del(src)
					else
						usr << "You don't have enough Action Points to do that!"

		Minor_Mana_Potion
			wearable = null
			attack_type = "Disposable"
			value = 15
			icon = 'ob_pills.dmi'  //Need green potion art
			desc = "A minor mana restoration potion."

			verb
				Drink_Minor_Mana_Potion()
					if(usr.APDrain(2))
						usr.MPGain(5 + rand(5))
						oview() << "[usr] drinks a potion."
						del(src)
					else
						usr << "You don't have enough Action Points to do that!"

		Fleet_Foot_Potion
			wearable = null
			attack_type = "Disposable"
			value = 15
			icon = 'ob_pills.dmi'  //Need green potion art
			desc = "Allows the drinker to walk faster."

			verb
				Drink_Minor_Mana_Potion()
					if(usr.APDrain(2))
						usr.move_rate -= 0.3
						oview() << "[usr] drinks a potion."
						sleep(1200)
						usr << "You Fleet Foot Potion has worn off"
						usr.move_rate += 0.3
						del(src)
					else
						usr << "You don't have enough Action Points to do that!"

		Stone_of_Return
			wearable = "misc"
			value = 15
			icon = 'ob_pills.dmi'  //Need green potion art
			desc = "A stone that pulses with energy."

			verb
				Use_Stone_of_Return()
					if(usr.APDrain(2))
						usr.Move(locate(50, 50, 1))
	}
}
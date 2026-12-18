obj
{
	Throwing
	{
		Short_Bow
		{
			wearable = "R_hand"
			value = 15
			attack_type = "Throwing"
			icon = 'ob_throwwing_weapons.dmi'
			desc = "A great weapon to start with.\n Attacks:\n  Loft (0 Throwing Skill)\n  Volly (20 Throwing Skill)"

			md_mod   = 000 // melee damage
			mab_mod  = 000 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 004 // Ranged Damage Bonus
			rab_mod  = 004 // Ranged attack bonus
			rad_mod  = 000 // Ranged attack dodge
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

			fire_mod = 000 //fire magic mod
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
				AddVerbs()
					usr.verbs += /obj/proc/Loft
					usr << "You can now use Loft."
					if(usr.thw_skl >= 20)
						usr.verbs += /obj/proc/Volly
						usr << "You can now use Volly."
					else
						usr << "You need [20 - usr.thw_skl] more Throwing Skill to use Volly."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Loft
					usr.verbs -= /obj/proc/Volly
		}

		Throwing_Daggers
		{
			wearable = "R_hand"
			value = 15
			attack_type = "Throwing"
			icon = 'ob_throwwing_weapons.dmi'
			desc = "Balanced for throwing.\n Attacks:\n  Lob (0 Throwing Skill)\n  Throw (10 Throwing Skill)"

			md_mod   = 000 // melee damage
			mab_mod  = 000 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 004 // Ranged Damage Bonus
			rab_mod  = 004 // Ranged attack bonus
			rad_mod  = 000 // Ranged attack dodge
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

			fire_mod = 000 //fire magic mod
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
				AddVerbs()
					usr.verbs += /obj/proc/Lob
					usr << "You can now use Lob."
					if(usr.thw_skl >= 10)
						usr.verbs += /obj/proc/Throw
						usr << "You can now use Throw."
					else
						usr << "You need [10 - usr.thw_skl] more Throwing Skill to use Throw."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Lob
					usr.verbs -= /obj/proc/Throw
		}

		Throwing_Axes
		{
			wearable = "R_hand"
			value = 45
			attack_type = "Throwing"
			icon = 'ob_throwwing_weapons.dmi'
			desc = "Balanced for throwing.\n Attacks:\n  Lob (0 Throwing Skill)\n  Throw (16 Throwing Skill)\n  Hurl (32 Throwing Skill)"

			md_mod   = 000 // melee damage
			mab_mod  = 000 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 9 // Ranged Damage Bonus
			rab_mod  = 9 // Ranged attack bonus
			rad_mod  = 000 // Ranged attack dodge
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
			thw_mod = 002 //throwing mod
			smg_mod = 000 //small gun mod
			bgg_mod = 000 //big gun mod

			fire_mod = 000 //fire magic mod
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
				AddVerbs()
					usr.verbs += /obj/proc/Lob
					usr << "You can now use Lob."
					if(usr.thw_skl >= 16)
						usr.verbs += /obj/proc/Throw
						usr << "You can now use Throw."
					else
						usr << "You need [16 - usr.thw_skl] more Throwing Skill to use Throw."
					if(usr.thw_skl >= 32)
						usr.verbs += /obj/proc/Hurl
						usr << "You can now use Hurl."
					else
						usr << "You need [32 - usr.thw_skl] more Throwing Skill to use Hurl."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Lob
					usr.verbs -= /obj/proc/Throw
					usr.verbs -= /obj/proc/Hurl
		}

		Box_of_Grenades
		{
			wearable = "R_hand"
			value = 75
			attack_type = "Throwing"
			icon = 'ob_throwwing_weapons.dmi'
			desc = "Makes a great Gift.\n Attacks:\n  Smoke Bomb (10 Throwing Skill)\n  Tear Gas (10 Throwing Skill)"

			md_mod   = 000 // melee damage
			mab_mod  = 000 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 11  // Ranged Damage Bonus
			rab_mod  = 11  // Ranged attack bonus
			rad_mod  = 000 // Ranged attack dodge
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

			fire_mod = 000 //fire magic mod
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
				AddVerbs()
					if(usr.thw_skl >= 10)
						usr.verbs += /obj/proc/Smoke_Bomb
						usr << "You can now use Smoke Bomb."
					else
						usr << "You need [10 - usr.thw_skl] more Throwing Skill to use Smoke Bomb."
					if(usr.thw_skl >= 10)
						usr.verbs += /obj/proc/Tear_Gas
						usr << "You can now use Tear Gas."
					else
						usr << "You need [10 - usr.thw_skl] more Throwing Skill to use Tear_Gas."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Smoke_Bomb
					usr.verbs -= /obj/proc/Tear_Gas
		}

		Shurikins
		{
			wearable = "R_hand"
			value = 65
			attack_type = "Throwing"
			icon = 'ob_throwwing_weapons.dmi'
			desc = "A Ninja Must Have.\n Attacks:\n  Lob (0 Throwing Skill)\n  Throw (10 Throwing Skill)"

			md_mod   = 000 // melee damage
			mab_mod  = 000 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 8 // Ranged Damage Bonus
			rab_mod  = 19 // Ranged attack bonus
			rad_mod  = 000 // Ranged attack dodge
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

			fire_mod = 000 //fire magic mod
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
				AddVerbs()
					usr.verbs += /obj/proc/Lob
					usr << "You can now use Lob."
					if(usr.thw_skl >= 10)
						usr.verbs += /obj/proc/Throw
						usr << "You can now use Throw."
					else
						usr << "You need [10 - usr.thw_skl] more Throwing Skill to use Throw."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Lob
					usr.verbs -= /obj/proc/Throw
		}
	}
}
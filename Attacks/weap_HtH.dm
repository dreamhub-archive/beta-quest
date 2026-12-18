obj
{

	Hand_to_Hand
	{
		Wolf_Stance
		{
			wearable = "R_hand"
			value = 50
			attack_type = "Hand_To_Hand"
			icon = 'ob_unarmeds.dmi'
			desc = "An offensive combat pose.\n Attacks:\n  Kick (10 Hand to Hand Skill)\n  Karate Chop (16 Hand to Hand Skill)\n  Upper Cut (22 Hand to Hand Skill)\n  Punch Juggle (28 Hand to Hand Skill)\n  Leg Sweep (34 Hand to Hand Skill)"

			md_mod   = 010 // melee damage
			mab_mod  = 010 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 000 // Ranged Damage Bonus
			rab_mod  = 000 // Ranged attack bonus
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

			hth_mod = 004 //hand to hand mod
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

			strength_mod     = 002 //strength mod
			speed_mod        = 000 //speed mod
			constitution_mod = 000 //constitution mod
			intelligence_mod = 000 //intelligence mod
			luck_mod         = 000 //luck mod

			proc
				AddVerbs()
					if(usr.hth_skl >= 10)
						usr.verbs += /obj/proc/Kick
						usr << "You can now use Kick."
					else
						usr << "You need [10 - usr.hth_skl] more Hand to Hand Skill to use Kick."
					if(usr.hth_skl >= 16)
						usr.verbs += /obj/proc/Karate_Chop
						usr << "You can now use Karate Chop."
					else
						usr << "You need [16 - usr.hth_skl] more Hand to Hand Skill to use Karate Chop."
					if(usr.hth_skl >= 22)
						usr.verbs += /obj/proc/Upper_Cut
						usr << "You can now use Upper Cut."
					else
						usr << "You need [22 - usr.hth_skl] more Hand to Hand Skill to use Upper Cut."
					if(usr.hth_skl >= 28)
						usr.verbs += /obj/proc/Punch_Juggle
						usr << "You can now use Punch Juggle."
					else
						usr << "You need [28 - usr.hth_skl] more Hand to Hand Skill to use Punch Juggle."
					if(usr.hth_skl >= 34)
						usr.verbs += /obj/proc/Leg_Sweep
						usr << "You can now use Leg Sweep."
					else
						usr << "You need [34 - usr.hth_skl] more Hand to Hand Skill to use Leg Sweep."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Kick
					usr.verbs -= /obj/proc/Karate_Chop
					usr.verbs -= /obj/proc/Upper_Cut
					usr.verbs -= /obj/proc/Punch_Juggle
					usr.verbs -= /obj/proc/Leg_Sweep
		}

		Tiger_Stance
		{
			wearable = "R_hand"
			value = 50
			attack_type = "Hand_To_Hand"
			icon = 'ob_unarmeds.dmi'
			desc = "A speedy combat pose.\n Attacks:\n  Kick (16 Hand to Hand Skill)\n  Karate Chop (22 Hand to Hand Skill)\n  Upper Cut (28 Hand to Hand Skill)\n  Punch Juggle (34 Hand to Hand Skill)\n  Leg Sweep (40 Hand to Hand Skill)"

			md_mod   = 005 // melee damage
			mab_mod  = 005 // melee attack bonus
			mad_mod  = 005 // melee attack dodge
			rd_mod   = 000 // Ranged Damage Bonus
			rab_mod  = 000 // Ranged attack bonus
			rad_mod  = 005 // Ranged attack dodge
			mgd_mod  = 000 // Magic Damage
			mgab_mod = 000 // Magic attack bonus
			mgad_mod = 005 // Magic attack dodge
			pdr_mod  = 000 // melee damage resistance
			mgdr_mod = 000 // magic damage resistance

			km_mod = 000 // karma modifier
			ap_mod = 000 // action points
			hp_mod = 000 // hit points
			mp_mod = 000 // mana points

			hth_mod = 002 //hand to hand mod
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
			speed_mod        = 002 //speed mod
			constitution_mod = 000 //constitution mod
			intelligence_mod = 000 //intelligence mod
			luck_mod         = 000 //luck mod

			proc
				AddVerbs()
					if(usr.hth_skl >= 16)
						usr.verbs += /obj/proc/Kick
						usr << "You can now use Kick."
					else
						usr << "You need [16 - usr.hth_skl] more Hand to Hand Skill to use Kick."
					if(usr.hth_skl >= 22)
						usr.verbs += /obj/proc/Karate_Chop
						usr << "You can now use Karate Chop."
					else
						usr << "You need [22 - usr.hth_skl] more Hand to Hand Skill to use Karate Chop."
					if(usr.hth_skl >= 28)
						usr.verbs += /obj/proc/Upper_Cut
						usr << "You can now use Upper Cut."
					else
						usr << "You need [28 - usr.hth_skl] more Hand to Hand Skill to use Upper Cut."
					if(usr.hth_skl >= 34)
						usr.verbs += /obj/proc/Punch_Juggle
						usr << "You can now use Punch Juggle."
					else
						usr << "You need [34 - usr.hth_skl] more Hand to Hand Skill to use Punch Juggle."
					if(usr.hth_skl >= 40)
						usr.verbs += /obj/proc/Leg_Sweep
						usr << "You can now use Leg Sweep."
					else
						usr << "You need [40 - usr.hth_skl] more Hand to Hand Skill to use Leg Sweep."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Kick
					usr.verbs -= /obj/proc/Karate_Chop
					usr.verbs -= /obj/proc/Upper_Cut
					usr.verbs -= /obj/proc/Punch_Juggle
					usr.verbs -= /obj/proc/Leg_Sweep
		}

		Bear_Stance
		{
			wearable = "R_hand"
			value = 50
			attack_type = "Hand_To_Hand"
			icon = 'ob_unarmeds.dmi'
			desc = "A power focused combat pose.\n Attacks:\n  Kick (14 Hand to Hand Skill)\n  Karate Chop (20 Hand to Hand Skill)\n  Upper Cut (16 Hand to Hand Skill)\n  Punch Juggle (32 Hand to Hand Skill)\n  Leg Sweep (38 Hand to Hand Skill)"

			md_mod   = 020 // melee damage
			mab_mod  = 000 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 000 // Ranged Damage Bonus
			rab_mod  = 000 // Ranged attack bonus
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

			hth_mod = 003 //hand to hand mod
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

			strength_mod     = 002 //strength mod
			speed_mod        = 000 //speed mod
			constitution_mod = 000 //constitution mod
			intelligence_mod = 000 //intelligence mod
			luck_mod         = 000 //luck mod

			proc
				AddVerbs()
					if(usr.hth_skl >= 14)
						usr.verbs += /obj/proc/Kick
						usr << "You can now use Kick."
					else
						usr << "You need [14 - usr.hth_skl] more Hand to Hand Skill to use Kick."
					if(usr.hth_skl >= 20)
						usr.verbs += /obj/proc/Karate_Chop
						usr << "You can now use Karate Chop."
					else
						usr << "You need [20 - usr.hth_skl] more Hand to Hand Skill to use Karate Chop."
					if(usr.hth_skl >= 16)
						usr.verbs += /obj/proc/Upper_Cut
						usr << "You can now use Upper Cut."
					else
						usr << "You need 16 - usr.hth_skl] more Hand to Hand Skill to use Upper Cut."
					if(usr.hth_skl >= 32)
						usr.verbs += /obj/proc/Punch_Juggle
						usr << "You can now use Punch Juggle."
					else
						usr << "You need [32 - usr.hth_skl] more Hand to Hand Skill to use Punch Juggle."
					if(usr.hth_skl >= 38)
						usr.verbs += /obj/proc/Leg_Sweep
						usr << "You can now use Leg Sweep."
					else
						usr << "You need [38 - usr.hth_skl] more Hand to Hand Skill to use Leg Sweep."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Kick
					usr.verbs -= /obj/proc/Karate_Chop
					usr.verbs -= /obj/proc/Upper_Cut
					usr.verbs -= /obj/proc/Punch_Juggle
					usr.verbs -= /obj/proc/Leg_Sweep
		}

		Oak_Stance
		{
			wearable = "R_hand"
			value = 50
			attack_type = "Hand_To_Hand"
			icon = 'ob_unarmeds.dmi'
			desc = "A defensive combat pose.\n Attacks:\n  Kick (18 Hand to Hand Skill)\n  Karate Chop (24 Hand to Hand Skill)\n  Upper Cut (30 Hand to Hand Skill)\n  Punch Juggle (36 Hand to Hand Skill)\n  Leg Sweep (44 Hand to Hand Skill)"

			md_mod   = 002 // melee damage
			mab_mod  = 002 // melee attack bonus
			mad_mod  = 005 // melee attack dodge
			rd_mod   = 000 // Ranged Damage Bonus
			rab_mod  = 000 // Ranged attack bonus
			rad_mod  = 005 // Ranged attack dodge
			mgd_mod  = 000 // Magic Damage
			mgab_mod = 000 // Magic attack bonus
			mgad_mod = 005 // Magic attack dodge
			pdr_mod  = 005 // melee damage resistance
			mgdr_mod = 005 // magic damage resistance

			km_mod = 000 // karma modifier
			ap_mod = 000 // action points
			hp_mod = 000 // hit points
			mp_mod = 000 // mana points

			hth_mod = 002 //hand to hand mod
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
			constitution_mod = 002 //constitution mod
			intelligence_mod = 000 //intelligence mod
			luck_mod         = 000 //luck mod

			proc
				AddVerbs()
					if(usr.hth_skl >= 18)
						usr.verbs += /obj/proc/Kick
						usr << "You can now use Kick."
					else
						usr << "You need [18 - usr.hth_skl] more Hand to Hand Skill to use Kick."
					if(usr.hth_skl >= 24)
						usr.verbs += /obj/proc/Karate_Chop
						usr << "You can now use Karate Chop."
					else
						usr << "You need [24 - usr.hth_skl] more Hand to Hand Skill to use Karate Chop."
					if(usr.hth_skl >= 30)
						usr.verbs += /obj/proc/Upper_Cut
						usr << "You can now use Upper Cut."
					else
						usr << "You need [30 - usr.hth_skl] more Hand to Hand Skill to use Upper Cut."
					if(usr.hth_skl >= 36)
						usr.verbs += /obj/proc/Punch_Juggle
						usr << "You can now use Punch Juggle."
					else
						usr << "You need [36 - usr.hth_skl] more Hand to Hand Skill to use Punch Juggle."
					if(usr.hth_skl >= 44)
						usr.verbs += /obj/proc/Leg_Sweep
						usr << "You can now use Leg Sweep."
					else
						usr << "You need [44 - usr.hth_skl] more Hand to Hand Skill to use Leg Sweep."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Kick
					usr.verbs -= /obj/proc/Karate_Chop
					usr.verbs -= /obj/proc/Upper_Cut
					usr.verbs -= /obj/proc/Punch_Juggle
					usr.verbs -= /obj/proc/Leg_Sweep
		}

		Snake_Stance
		{
			wearable = "R_hand"
			value = 50
			attack_type = "Hand_To_Hand"
			icon = 'ob_unarmeds.dmi'
			desc = "A magic enchancing stance.\n Attacks:\n  Kick (20 Hand to Hand Skill)\n  Karate Chop (26 Hand to Hand Skill)\n  Upper Cut (32 Hand to Hand Skill)\n  Punch Juggle (38 Hand to Hand Skill)\n  Leg Sweep (48 Hand to Hand Skill)"

			md_mod   = 005 // melee damage
			mab_mod  = 005 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 000 // Ranged Damage Bonus
			rab_mod  = 000 // Ranged attack bonus
			rad_mod  = 000 // Ranged attack dodge
			mgd_mod  = 003 // Magic Damage
			mgab_mod = 003 // Magic attack bonus
			mgad_mod = 003 // Magic attack dodge
			pdr_mod  = 000 // melee damage resistance
			mgdr_mod = 000 // magic damage resistance

			km_mod = 000 // karma modifier
			ap_mod = 000 // action points
			hp_mod = 000 // hit points
			mp_mod = 000 // mana points

			hth_mod = 001 //hand to hand mod
			sla_mod = 000 //slashing mod
			prc_mod = 000 //piercing mod
			bsh_mod = 000 //bashing mod
			thw_mod = 000 //throwing mod
			smg_mod = 000 //small gun mod
			bgg_mod = 000 //big gun mod

			fire_mod = 001 //fire magic mod
			erth_mod = 001 //earth magic mod
			watr_mod = 001 //water magic mod
			wind_mod = 001 //wind magic mod
			dark_mod = 001 //dark magic mod
			whte_mod = 001 //light magic mod

			ap_regen_mod = 000 //Action point regeneration mod
			hp_regen_mod = 000 //healtn point regeneration mod
			mp_regen_mod = 000 //magic point regeneration mod

			strength_mod     = 000 //strength mod
			speed_mod        = 000 //speed mod
			constitution_mod = 000 //constitution mod
			intelligence_mod = 001 //intelligence mod
			luck_mod         = 000 //luck mod

			proc
				AddVerbs()
					if(usr.hth_skl >= 20)
						usr.verbs += /obj/proc/Kick
						usr << "You can now use Kick."
					else
						usr << "You need [20 - usr.hth_skl] more Hand to Hand Skill to use Kick."
					if(usr.hth_skl >= 26)
						usr.verbs += /obj/proc/Karate_Chop
						usr << "You can now use Karate Chop."
					else
						usr << "You need [26 - usr.hth_skl] more Hand to Hand Skill to use Karate Chop."
					if(usr.hth_skl >= 32)
						usr.verbs += /obj/proc/Upper_Cut
						usr << "You can now use Upper Cut."
					else
						usr << "You need [32 - usr.hth_skl] more Hand to Hand Skill to use Upper Cut."
					if(usr.hth_skl >= 38)
						usr.verbs += /obj/proc/Punch_Juggle
						usr << "You can now use Punch Juggle."
					else
						usr << "You need [38 - usr.hth_skl] more Hand to Hand Skill to use Punch Juggle."
					if(usr.hth_skl >= 48)
						usr.verbs += /obj/proc/Leg_Sweep
						usr << "You can now use Leg Sweep."
					else
						usr << "You need [48 - usr.hth_skl] more Hand to Hand Skill to use Leg Sweep."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Kick
					usr.verbs -= /obj/proc/Karate_Chop
					usr.verbs -= /obj/proc/Upper_Cut
					usr.verbs -= /obj/proc/Punch_Juggle
					usr.verbs -= /obj/proc/Leg_Sweep
		}

	}
}
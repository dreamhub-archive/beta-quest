obj
{
	Big_Gun
	{
		Shot_Gun
		{
			wearable = "R_hand"
			value = 20
			attack_type = "Big Guns"
			icon = 'ob_bigguns.dmi'
			desc = "The smallest of the big.\n Attacks:\n  Bouble Tap (0 Big Gun Skill)"

			md_mod   = 000 // melee damage
			mab_mod  = 000 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 006 // Ranged Damage Bonus
			rab_mod  = 001 // Ranged attack bonus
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
					usr.verbs += /obj/proc/Double_Tap
					usr << "You can now use Double Tap."

				RemoveVerbs()
					usr.verbs -= /obj/proc/Double_Tap
		}

		Grenade_Launcher
		{
			wearable = "R_hand"
			value = 55
			attack_type = "Big Guns"
			icon = 'ob_bigguns.dmi'
			desc = "A quite devistating weapon.\n Attacks:\n  Explosive Round (10 Big Gun Skill)\n  Smoke Bomb (20 Throwing Skill)\n  Tear Gas (20 Throwing Skill)"

			md_mod   = 000 // melee damage
			mab_mod  = 000 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 010 // Ranged Damage Bonus
			rab_mod  = 005 // Ranged attack bonus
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
					if(usr.bgg_skl >= 10)
						usr.verbs += /obj/proc/Explosive_Round
						usr << "You can now use Explosive Round."
					else
						usr << "You need [10 - usr.smg_skl] more Big Gun Skill to use Explosive Rounds."
					if(usr.thw_skl >= 20)
						usr.verbs += /obj/proc/Smoke_Bomb
						usr << "You can now use Smoke Bomb."
					else
						usr << "You need [20 - usr.thw_skl] more Throwing Skill to use Smoke Bomb."
					if(usr.thw_skl >= 20)
						usr.verbs += /obj/proc/Tear_Gas
						usr << "You can now use Tear Gas."
					else
						usr << "You need [20 - usr.thw_skl] more Throwing Skill to use Tear Gas."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Explosive_Round
					usr.verbs -= /obj/proc/Smoke_Bomb
					usr.verbs -= /obj/proc/Tear_Gas
		}

		Bazooka
		{
			wearable = "R_hand"
			value = 95
			attack_type = "Big Guns"
			icon = 'ob_bigguns.dmi'
			desc = "A quite devistating weapon.\n Attacks:\n  Shoot (0 Small Gun Skill)\n  Explosive Round (20 Big Gun Skill)"

			md_mod   = 000 // melee damage
			mab_mod  = 000 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 025 // Ranged Damage Bonus
			rab_mod  = 005 // Ranged attack bonus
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
					usr.verbs += /obj/proc/Shoot
					usr << "You can now use Shoot."
					if(usr.bgg_skl >= 20)
						usr.verbs += /obj/proc/Explosive_Round
						usr << "You can now use Explosive Round."
					else
						usr << "You need [20 - usr.smg_skl] more Big Gun Skill to use Explosive Rounds."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Shoot
					usr.verbs -= /obj/proc/Explosive_Round
		}

		AK_47
		{
			wearable = "R_hand"
			value = 35
			attack_type = "Big Guns"
			icon = 'ob_bigguns.dmi'
			desc = "A fast firing weapon.\n Attacks:\n  Double Tap (0 Big Gun Skill)\n  Three Round Burst (14 Big Gun skill)"

			md_mod   = 000 // melee damage
			mab_mod  = 000 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 006 // Ranged Damage Bonus
			rab_mod  = 006 // Ranged attack bonus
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
					usr.verbs += /obj/proc/Double_Tap
					usr << "You can now use Double Tap."
					if(usr.bgg_skl >= 14)
						usr.verbs += /obj/proc/Three_Round_Burst
						usr << "You can now use Three Round Burst."
					else
						usr << "You need [14 - usr.bgg_skl] more Big Gun Skill to use Three Round Burst."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Double_Tap
					usr.verbs -= /obj/proc/Three_Round_Burst
		}

		Mini_Gun
		{
			wearable = "R_hand"
			value = 65
			attack_type = "Small Guns"
			icon = 'ob_bigguns.dmi'
			desc = "Leaves quite a mess.\n Attacks:\n  Bash (0 Bashing Skill)\n  Three Round Burst (10 Big Gun Skill)\n  Full Auto (20 Big Gun Skill)"

			md_mod   = 000 // melee damage
			mab_mod  = 000 // melee attack bonus
			mad_mod  = -10 // melee attack dodge
			rd_mod   = 020 // Ranged Damage Bonus
			rab_mod  = 010 // Ranged attack bonus
			rad_mod  = -10 // Ranged attack dodge
			mgd_mod  = 000 // Magic Damage
			mgab_mod = 000 // Magic attack bonus
			mgad_mod = -10 // Magic attack dodge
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
					usr.verbs += /obj/proc/Bash
					usr << "You can now use Bash."
					if(usr.bgg_skl >= 10)
						usr.verbs += /obj/proc/Three_Round_Burst
						usr << "You can now use Three Round Burst."
					else
						usr << "You need [10 - usr.bgg_skl] more Big Gun Skill to use Three Round Burst."
					if(usr.bgg_skl >= 20)
						usr.verbs += /obj/proc/Full_Auto
						usr << "You can now use Full Auto."
					else
						usr << "You need [20 - usr.bgg_skl] more Big Gun Skill to use Full Auto."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Bash
					usr.verbs -= /obj/proc/Three_Round_Burst
					usr.verbs -= /obj/proc/Full_Auto
		}
	}
}
obj
{
	Small_Gun
	{
		Training_Pistol
		{
			wearable = "R_hand"
			value = 15
			attack_type = "Small Guns"
			icon = 'ob_smallguns.dmi'
			desc = "A great weapon to start with.\n Attacks:\n  Snap Shot (0 Small Guns Skill)\n  Shoot (10 Small Guns Skill)"

			md_mod   = 000 // melee damage
			mab_mod  = 000 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 003 // Ranged Damage Bonus
			rab_mod  = 003 // Ranged attack bonus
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
					usr.verbs += /obj/proc/Snap_Shot
					usr << "You can now use Snap Shot."
					if(usr.smg_skl >= 10)
						usr.verbs += /obj/proc/Shoot
						usr << "You can now use Shoot."
					else
						usr << "You need [10 - usr.smg_skl] more Small Gun Skill to use Shoot."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Snap_Shot
					usr.verbs -= /obj/proc/Shoot
		}

		Glock_Pistol
		{
			wearable = "R_hand"
			value = 30
			attack_type = "Small Guns"
			icon = 'ob_smallguns.dmi'
			desc = "The weapon of the street.\n Attacks:\n  Snap Shot (0 Small Guns Skill)\n  Shoot (10 Small Guns Skill)"

			md_mod   = 000 // melee damage
			mab_mod  = 000 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 005 // Ranged Damage Bonus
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
					usr.verbs += /obj/proc/Snap_Shot
					usr << "You can now use Snap Shot."
					if(usr.smg_skl >= 10)
						usr.verbs += /obj/proc/Shoot
						usr << "You can now use Shoot."
					else
						usr << "You need [10 - usr.smg_skl] more Small Gun Skill to use Shoot."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Snap_Shot
					usr.verbs -= /obj/proc/Shoot
		}

		Old_Uzi
		{
			wearable = "R_hand"
			value = 35
			attack_type = "Small Guns"
			icon = 'ob_smallguns.dmi'
			desc = "A nice gun for a young mobster.\n Attacks:\n  Snap Shot (0 Small Guns Skill)\n  Shoot (14 Small Guns Skill)\n  Three Round Burst (0 Big Guns Skill)"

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
					usr.verbs += /obj/proc/Snap_Shot
					usr << "You can now use Snap Shot."
					if(usr.smg_skl >= 14)
						usr.verbs += /obj/proc/Shoot
						usr << "You can now use Shoot."
					else
						usr << "You need [14 - usr.smg_skl] more Small Gun Skill to use Shoot."
					if(usr.bgg_skl >= 24)
						usr.verbs += /obj/proc/Three_Round_Burst
						usr << "You can now use Three Round Burst."
					else
						usr << "You need [24 - usr.bgg_skl] more Big Gun Skill to use Three Round Burst."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Snap_Shot
					usr.verbs -= /obj/proc/Shoot
					usr.verbs -= /obj/proc/Three_Round_Burst
		}

		Green_Laser_Pistol
		{
			wearable = "R_hand"
			value = 55
			attack_type = "Small Guns"
			icon = 'ob_smallguns.dmi'
			desc = "A weapon of science.\n Attacks:\n  Snap Shot (0 Small Guns Skill)\n  Shoot (20 Small Guns Skill)\n  Head Shot (30 Small Guns Skill)"

			md_mod   = 000 // melee damage
			mab_mod  = 000 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 8   // Ranged Damage Bonus
			rab_mod  = 8   // Ranged attack bonus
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
			erth_mod = 002 //earth magic mod
			watr_mod = 000 //water magic mod
			wind_mod = -3  //wind magic mod
			dark_mod = 000 //dark magic mod
			whte_mod = 000 //light magic mod

			ap_regen_mod = 000 //Action point regeneration mod
			hp_regen_mod = 000 //healtn point regeneration mod
			mp_regen_mod = 000 //magic point regeneration mod

			strength_mod     = 000 //strength mod
			speed_mod        = 000 //speed mod
			constitution_mod = 000 //constitution mod
			intelligence_mod = 1 //intelligence mod
			luck_mod         = 000 //luck mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Snap_Shot
					usr << "You can now use Snap Shot."
					if(usr.smg_skl >= 20)
						usr.verbs += /obj/proc/Shoot
						usr << "You can now use Shoot."
					else
						usr << "You need [20 - usr.smg_skl] more Small Gun Skill to use Shoot."
					if(usr.smg_skl >= 30)
						usr.verbs += /obj/proc/Head_Shot
						usr << "You can now use Head Shot."
					else
						usr << "You need [30 - usr.smg_skl] more Small Skill to use Head Shot."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Snap_Shot
					usr.verbs -= /obj/proc/Shoot
					usr.verbs -= /obj/proc/Head_Shot
		}

		Stock_Rifle
		{
			wearable = "R_hand"
			value = 75
			attack_type = "Small Guns"
			icon = 'ob_smallguns.dmi'
			desc = "A classic with game hunters.\n Attacks:\n  Shoot (0 Small Guns Skill)\n  Aim (20 Small Guns Skill)\n  Head Shot (30 Small Guns Skill)\n  Warning Shot (30 Small Guns Skill)"

			md_mod   = -05 // melee damage
			mab_mod  = -05 // melee attack bonus
			mad_mod  = -05 // melee attack dodge
			rd_mod   = 015 // Ranged Damage Bonus
			rab_mod  = 015 // Ranged attack bonus
			rad_mod  = -05 // Ranged attack dodge
			mgd_mod  = 000 // Magic Damage
			mgab_mod = 000 // Magic attack bonus
			mgad_mod = -05 // Magic attack dodge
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
			smg_mod = 002 //small gun mod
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
					if(usr.smg_skl >= 20)
						usr.verbs += /obj/proc/Aim
						usr << "You can now use Aim."
					else
						usr << "You need [20 - usr.smg_skl] more Small Gun Skill to use Aim."
					if(usr.smg_skl >= 30)
						usr.verbs += /obj/proc/Head_Shot
						usr << "You can now use Head Shot."
					else
						usr << "You need [30 - usr.smg_skl] more Small Gun Skill to use Head Shot."
					if(usr.smg_skl >= 30)
						usr.verbs += /obj/proc/Warning_Shot
						usr << "You can now use Warning Shot."
					else
						usr << "You need [30 - usr.smg_skl] more Small Gun Skill to use Warning Shot."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Shoot
					usr.verbs -= /obj/proc/Aim
					usr.verbs -= /obj/proc/Head_Shot
					usr.verbs -= /obj/proc/Warning_Shot
		}

		Jimbo_Gun
		{
			name = "Jimbo's Six Shooter"
			wearable = "ambi"
			value = 150
			attack_type = "Small Guns"
			icon = 'ob_smallguns.dmi'
			desc = "Illegal in most places.\n Attacks:\n  Shoot (5 Small Guns Skill)\n  Aim (10 Small Guns Skill)\n  Head Shot (15 Small Guns Skill)\n  Warning Shot (20 Small Guns Skill)"

			md_mod   = 002 // melee damage
			mab_mod  = 000 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 010 // Ranged Damage Bonus
			rab_mod  = 010 // Ranged attack bonus
			rad_mod  = 000 // Ranged attack dodge
			mgd_mod  = 000 // Magic Damage
			mgab_mod = 000 // Magic attack bonus
			mgad_mod = 000 // Magic attack dodge
			pdr_mod  = 000 // melee damage resistance
			mgdr_mod = 000 // magic damage resistance

			km_mod = -14 // karma modifier
			ap_mod = 000 // action points
			hp_mod = 000 // hit points
			mp_mod = 000 // mana points

			hth_mod = 000 //hand to hand mod
			sla_mod = 000 //slashing mod
			prc_mod = 000 //piercing mod
			bsh_mod = 000 //bashing mod
			thw_mod = 000 //throwing mod
			smg_mod = 005 //small gun mod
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
			luck_mod         = 2 //luck mod

			proc
				AddVerbs()
					if(usr.smg_skl >= 5)
						usr.verbs += /obj/proc/Shoot
						usr << "You can now use Shoot."
					else
						usr << "You need [5 - usr.smg_skl] more Small Gun Skill to use Shoot."
					if(usr.smg_skl >= 10)
						usr.verbs += /obj/proc/Aim
						usr << "You can now use Aim."
					else
						usr << "You need [10 - usr.smg_skl] more Small Gun Skill to use Aim."
					if(usr.smg_skl >= 15)
						usr.verbs += /obj/proc/Head_Shot
						usr << "You can now use Head Shot."
					else
						usr << "You need [15 - usr.smg_skl] more Small Gun Skill to use Head Shot."
					if(usr.smg_skl >= 20)
						usr.verbs += /obj/proc/Warning_Shot
						usr << "You can now use Warning Shot."
					else
						usr << "You need [20 - usr.smg_skl] more Small Gun Skill to use Warning Shot."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Shoot
					usr.verbs -= /obj/proc/Aim
					usr.verbs -= /obj/proc/Head_Shot
					usr.verbs -= /obj/proc/Warning_Shot
		}
	}
}

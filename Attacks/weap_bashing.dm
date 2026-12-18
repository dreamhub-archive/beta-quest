obj
{
	Bashing
	{
		Wooden_Club
		{
			wearable = "R_hand"
			value = 15
			attack_type = "Bashing"
			icon = 'ob_clubs.dmi'
			desc = "A great weapon to start with.\n Attacks:\n  Swing (0 Bashing Skill)\n  Bash (10 Bashing Skill)"

			md_mod   = 003 // melee damage
			mab_mod  = 003 // melee attack bonus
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
					usr << "You can now use Swing."
					usr.verbs += /obj/proc/Swing
					if(usr.bsh_skl >= 10)
						usr << "You can now use Bash."
						usr.verbs += /obj/proc/Bash
					else
						usr << "You need [10 - usr.bsh_skl] more Bashing Skill to use Bash."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Swing
					usr.verbs -= /obj/proc/Bash
		}

		Billy_Club
		{
			wearable = "R_hand"
			value = 35
			attack_type = "Bashing"
			icon = 'ob_clubs.dmi'
			desc = "Standard Issue.\n Attacks:\n  Swing (0 Bashing Skill)\n  Bash (20 Bashing Skill)"

			md_mod   = 005 // melee damage
			mab_mod  = 005 // melee attack bonus
			mad_mod  = 002 // melee attack dodge
			rd_mod   = 000 // Ranged Damage Bonus
			rab_mod  = 000 // Ranged attack bonus
			rad_mod  = 000 // Ranged attack dodge
			mgd_mod  = 000 // Magic Damage
			mgab_mod = 000 // Magic attack bonus
			mgad_mod = 000 // Magic attack dodge
			pdr_mod  = 001 // melee damage resistance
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
			speed_mod        = 000 //speed mod
			constitution_mod = 000 //constitution mod
			intelligence_mod = 000 //intelligence mod
			luck_mod         = 000 //luck mod

			proc
				AddVerbs()
					usr << "You can now use Swing."
					usr.verbs += /obj/proc/Swing
					if(usr.bsh_skl >= 20)
						usr.verbs += /obj/proc/Bash
						usr << "You can now use Bash."
					else
						usr << "You need [20 - usr.bsh_skl] more Bashing Skill to use Bash."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Swing
					usr.verbs -= /obj/proc/Bash
		}

		Wooden_Bat
		{
			wearable = "R_hand"
			value = 55
			attack_type = "Bashing"
			icon = 'ob_clubs.dmi'
			desc = "A good at block projectiles.\n Attacks:\n  Swing (0 Bashing Skill)\n  Bash (10 Bashing Skill)\n  Clobber (20 Bashing Skill)"

			md_mod   = 8 // melee damage
			mab_mod  = 8 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 000 // Ranged Damage Bonus
			rab_mod  = 000 // Ranged attack bonus
			rad_mod  = 003 // Ranged attack dodge
			mgd_mod  = 000 // Magic Damage
			mgab_mod = 000 // Magic attack bonus
			mgad_mod = 003 // Magic attack dodge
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
					usr.verbs += /obj/proc/Swing
					usr << "You can now use Swing."
					if(usr.bsh_skl >= 10)
						usr.verbs += /obj/proc/Bash
						usr << "You can now use Bash."
					else
						usr << "You need [10 - usr.bsh_skl] more Bashing Skill to use Bash."
					if(usr.bsh_skl >= 20)
						usr.verbs += /obj/proc/Clobber
					else
						usr << "You need [20 - usr.bsh_skl] more Bashing Skill to use Clobber."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Bash
					usr.verbs -= /obj/proc/Swing
					usr.verbs -= /obj/proc/Clobber
		}

		Cleric_Mace
		{
			wearable = "R_hand"
			value = 65
			attack_type = "Bashing"
			icon = 'ob_clubs.dmi'
			desc = "A almost holy weapon.\n Attacks:\n  Swing (0 Bashing Skill)\n  Bash (20 Bashing Skill)\n  Heal (20 Light Magic Skill)"

			md_mod   = 004 // melee damage
			mab_mod  = 004 // melee attack bonus
			mad_mod  = 002 // melee attack dodge
			rd_mod   = 000 // Ranged Damage Bonus
			rab_mod  = 000 // Ranged attack bonus
			rad_mod  = 000 // Ranged attack dodge
			mgd_mod  = 002 // Magic Damage
			mgab_mod = 000 // Magic attack bonus
			mgad_mod = 000 // Magic attack dodge
			pdr_mod  = 002 // melee damage resistance
			mgdr_mod = 001 // magic damage resistance

			km_mod = 005 // karma modifier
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
			dark_mod = -03 //dark magic mod
			whte_mod = 002 //light magic mod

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
					usr.verbs += /obj/proc/Swing
					usr << "You can now use Swing."
					if(usr.bsh_skl >= 20)
						usr.verbs += /obj/proc/Bash
						usr << "You can now use Bash."
					else
						usr << "You need [20 - usr.bsh_skl] more Bashing Skill to use Bash."
					if(usr.whte_skl >= 20)
						usr.verbs += /obj/proc/Heal
						usr << "You can now use Heal."
					else
						usr << "You need [20 - usr.whte_skl] more Light Magic Skill to use Heal."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Swing
					usr.verbs -= /obj/proc/Bash
					usr.verbs -= /obj/proc/Heal
		}

		Steel_Beam
		{
			wearable = "R_hand"
			value = 75
			attack_type = "Bashing"
			icon = 'ob_clubs.dmi'
			desc = "A large steel beam.\n Attacks:\n  Bash (10 Bashing Skill)\n  Smash (20 Bashing Skill)\n  Skull Crush (30 Bashing Skill)"

			md_mod   = 015 // melee damage
			mab_mod  = 015 // melee attack bonus
			mad_mod  = -3  // melee attack dodge
			rd_mod   = 000 // Ranged Damage Bonus
			rab_mod  = 000 // Ranged attack bonus
			rad_mod  = -3  // Ranged attack dodge
			mgd_mod  = 000 // Magic Damage
			mgab_mod = 000 // Magic attack bonus
			mgad_mod = -3  // Magic attack dodge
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
					if(usr.bsh_skl >= 10)
						usr.verbs += /obj/proc/Bash
						usr << "You can now use Bash."
					else
						usr << "You need [10 - usr.bsh_skl] more Bashing Skill to use Bash."
					if(usr.bsh_skl >= 20)
						usr.verbs += /obj/proc/Smash
						usr << "You can now use Smash."
					else
						usr << "You need [20 - usr.bsh_skl] more Bashing Skill to use Smash."
					if(usr.bsh_skl >= 30)
						usr.verbs += /obj/proc/Skull_Crush
						usr << "You can now use Skull Crush."
					else
						usr << "You need [30 - usr.bsh_skl] more Bashing Skill to use Skull Crush."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Bash
					usr.verbs -= /obj/proc/Smash
					usr.verbs -= /obj/proc/Skull_Crush
		}
	}
}
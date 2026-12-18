obj
{
	Piercing
	{
		Butter_Knife
			wearable = "R_hand"
			value = 15
			attack_type = "Piercing"
			icon = 'ob_knives.dmi'
			desc = "A great weapon to start with.\n Attacks:\n  Combat Poke (0 Piercing Skill)\n  Stab (10 Piercing Skill)"

			md_mod   = 002 // melee damage
			mab_mod  = 005 // melee attack bonus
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
					usr.verbs += /obj/proc/Combat_Poke
					usr << "You can now use Combat Poke."
					if(usr.prc_skl >= 10)
						usr.verbs += /obj/proc/Stab
						usr << "You can now use Stab."
					else
						usr << "You need [10 - usr.prc_skl] more Piercing Skill to use Stab."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Combat_Poke
					usr.verbs -= /obj/proc/Stab

		Switch_Blade
			wearable = "R_hand"
			value = 35
			attack_type = "Piercing"
			icon = 'ob_spears_forks.dmi'
			desc = "A good weapon in skilled hands.\n Attacks:\n  Combat Poke (0 Piercing Skill)\n  Stab (14 Piercing Skill)\n  Skewer (24 Piercing Skill)"

			md_mod   = 004 // melee damage
			mab_mod  = 8 // melee attack bonus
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
			prc_mod = 001 //piercing mod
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
					usr.verbs += /obj/proc/Combat_Poke
					usr << "You can now use Combat Poke."
					if(usr.prc_skl >= 14)
						usr.verbs += /obj/proc/Stab
						usr << "You can now use Stab."
					else
						usr << "You need [14 - usr.prc_skl] more Piercing Skill to use Stab."
					if(usr.prc_skl >= 24)
						usr.verbs += /obj/proc/Skewer
						usr << "You can now use Skewer."
					else
						usr << "You need [24 - usr.prc_skl] more Piercing Skill to use Skewer."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Combat_Poke
					usr.verbs -= /obj/proc/Stab
					usr.verbs -= /obj/proc/Skewer

		Wooden_Spear
			wearable = "R_hand"
			value = 55
			attack_type = "Piercing"
			icon = 'ob_spears_forks.dmi'
			desc = "A classic weapon.\n Attacks:\n  Combat Poke (0 Piercing Skill)\n  Stab (20 Piercing Skill)\n  Skewer (24 Piercing Skill)"

			md_mod   = 007 // melee damage
			mab_mod  = 011 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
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

			hth_mod = 000 //hand to hand mod
			sla_mod = 000 //slashing mod
			prc_mod = 001 //piercing mod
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
					usr.verbs += /obj/proc/Combat_Poke
					usr << "You can now use Combat Poke."
					if(usr.prc_skl >= 20)
						usr.verbs += /obj/proc/Stab
						usr << "You can now use Stab."
					else
						usr << "You need [20 - usr.prc_skl] more Piercing Skill to use Stab."
					if(usr.prc_skl >= 24)
						usr.verbs += /obj/proc/Skewer
						usr << "You can now use Skewer."
					else
						usr << "You need [24 - usr.prc_skl] more Piercing Skill to use Skewer."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Combat_Poke
					usr.verbs -= /obj/proc/Stab
					usr.verbs -= /obj/proc/Skewer

		Steel_Kryss
			wearable = "R_hand"
			value = 75
			attack_type = "Piercing"
			icon = 'ob_spears_forks.dmi'
			desc = "A weapon with powerfull attacks.\n Attacks:\n  Stab (14 Piercing Skill)\n  Kidney Pierce (24 Piercing Skill)\n  Tendon Cut (34 Piercing Skill)"

			md_mod   = 006 // melee damage
			mab_mod  = 014 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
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

			hth_mod = 000 //hand to hand mod
			sla_mod = 000 //slashing mod
			prc_mod = 001 //piercing mod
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
			speed_mod        = 001 //speed mod
			constitution_mod = 000 //constitution mod
			intelligence_mod = 000 //intelligence mod
			luck_mod         = 000 //luck mod

			proc
				AddVerbs()
					if(usr.prc_skl >= 14)
						usr.verbs += /obj/proc/Stab
						usr << "You can now use Stab."
					else
						usr << "You need [14 - usr.prc_skl] Piercing Skill to use Stab."
					if(usr.prc_skl >= 24)
						usr.verbs += /obj/proc/Kidney_Pierce
						usr << "You can now use Kidney Pierce."
					else
						usr << "You need [24 - usr.prc_skl] more Piercing Skill to use Kidney Pierce."
					if(usr.prc_skl >= 34)
						usr.verbs += /obj/proc/Tendon_Cut
						usr << "You can now use Tendon Cut."
					else
						usr << "You need [34 - usr.prc_skl] more Piercing Skill to use Tendon Cut."

				RemoveVerbs()
					usr.verbs -= /obj/proc/Stab
					usr.verbs -= /obj/proc/Kidney_Pierce
					usr.verbs -= /obj/proc/Tendon_Cut

		Assassian_Dagger
			wearable = "R_hand"
			value = 250
			attack_type = "Piercing"
			icon = 'ob_knives.dmi'
			desc = "A poisoned evil weapon.\n Attacks:\n  Combat Poke (0 Piercing Skill)\n  Stab (10 Piercing Skill)\n  Kidney Pierce (30 Piercing Skill)\n  Poison Blood (30 Dark Magic Skill)"

			md_mod   = 010 // melee damage
			mab_mod  = 015 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 000 // Ranged Damage Bonus
			rab_mod  = 000 // Ranged attack bonus
			rad_mod  = 000 // Ranged attack dodge
			mgd_mod  = 004 // Magic Damage
			mgab_mod = 000 // Magic attack bonus
			mgad_mod = 000 // Magic attack dodge
			pdr_mod  = 000 // melee damage resistance
			mgdr_mod = 000 // magic damage resistance

			km_mod = -8 // karma modifier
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
			dark_mod = 005 //dark magic mod
			whte_mod = -03 //light magic mod

			ap_regen_mod = 000 //Action point regeneration mod
			hp_regen_mod = 000 //healtn point regeneration mod
			mp_regen_mod = 000 //magic point regeneration mod

			strength_mod     = 000 //strength mod
			speed_mod        = 001 //speed mod
			constitution_mod = 000 //constitution mod
			intelligence_mod = 000 //intelligence mod
			luck_mod         = 000 //luck mod

			proc
				AddVerbs()
					usr.verbs += /obj/proc/Combat_Poke
					usr << "You can now use Combat Poke."
					if(usr.prc_skl >= 10)
						usr.verbs += /obj/proc/Stab
						usr << "You can now use Stab."
					else
						usr << "You need [10 - usr.prc_skl] more Piercing Skill to use Stab."
					if(usr.prc_skl >= 30)
						usr.verbs += /obj/proc/Kidney_Pierce
						usr << "You can now use Kidney Pierce."
					else
						usr << "You need [30 - usr.prc_skl] more Piercing Skill to use Kidney Pierce."
					if(usr.dark_skl >= 30)
						usr.verbs += /obj/proc/Poison_Blood
						usr << "You can now use Poison Blood."
					else
						usr << "You need [30 - usr.dark_skl] more Dark Magic Skill to use Poison Blood."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Combat_Poke
					usr.verbs -= /obj/proc/Stab
					usr.verbs -= /obj/proc/Kidney_Pierce
					usr.verbs -= /obj/proc/Poison_Blood

		Ivory_Lance
			wearable = "both"
			value = 150
			attack_type = "Piercing"
			icon = 'ob_knives.dmi'
			desc = "A very large weapon.\n Attacks:\n  Combat Poke (0 Piercing Skill)\n  Stab (10 Piercing Skill)\n  Kidney Pierce (20 Piercing Skill)"

			md_mod   = 020 // melee damage
			mab_mod  = 020 // melee attack bonus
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
					usr.verbs += /obj/proc/Combat_Poke
					usr << "You can now use Combat Poke."
					if(usr.prc_skl >= 10)
						usr.verbs += /obj/proc/Stab
						usr << "You can now use Stab."
					else
						usr << "You need [10 - usr.prc_skl] more Piercing Skill to use Stab."
					if(usr.prc_skl >= 20)
						usr.verbs += /obj/proc/Kidney_Pierce
						usr << "You can now use Kidney Pierce."
					else
						usr << "You need [20 - usr.prc_skl] more Piercing Skill to use Kidney Pierce."

				RemoveVerbs()
					usr.verbs -= /obj/proc/Combat_Poke
					usr.verbs -= /obj/proc/Stab
					usr.verbs -= /obj/proc/Kidney_Pierce
	}
}
obj
{
	Slashing
	{
		Wooden_Sword
		{
			wearable = "R_hand"
			value = 15
			attack_type = "Slashing"
			icon = 'ob_swords.dmi'
			desc = "A great weapon to start with.\n Attacks:\n  Slash (0 Slashing Skill)\n  Melee (10 Slashing Skill)"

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
			bsh_mod = 000 //Slashing mod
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
					usr.verbs += /obj/proc/Slash
					usr << "You can now use Slash."
					if(usr.sla_skl >= 10)
						usr.verbs += /obj/proc/Melee
						usr << "You can now use Melee."
					else
						usr << "You need [10 - usr.sla_skl] more Slashing Skill to use Melee."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Slash
					usr.verbs -= /obj/proc/Melee
		}

		Fencing_Rapier
		{
			wearable = "R_hand"
			value = 40
			attack_type = "Slashing"
			icon = 'ob_swords.dmi'
			desc = "A good weapon with a dull point.\n Attacks:\n  Slash (0 Slashing Skill)\n  Stab (14 Piercing Skill)\n  Feint (20 Slashing Skill)\n  Parry (20 Slashing Skill)"

			md_mod   = 003 // melee damage
			mab_mod  = 006 // melee attack bonus
			mad_mod  = 002 // melee attack dodge
			rd_mod   = 000 // Ranged Damage Bonus
			rab_mod  = 000 // Ranged attack bonus
			rad_mod  = 000 // Ranged attack dodge
			mgd_mod  = 000 // Magic Damage
			mgab_mod = 000 // Magic attack bonus
			mgad_mod = 000 // Magic attack dodge
			pdr_mod  = 002 // melee damage resistance
			mgdr_mod = 000 // magic damage resistance

			km_mod = 000 // karma modifier
			ap_mod = 000 // action points
			hp_mod = 000 // hit points
			mp_mod = 000 // mana points

			hth_mod = 000 //hand to hand mod
			sla_mod = 000 //slashing mod
			prc_mod = 000 //piercing mod
			bsh_mod = 000 //Slashing mod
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
					usr.verbs += /obj/proc/Slash
					usr << "You can now use Slash."
					if(usr.prc_skl >= 14)
						usr.verbs += /obj/proc/Stab
						usr << "You can now use Stab."
					else
						usr << "You need [14 - usr.prc_skl] more Piercing Skill to use Stab."
					if(usr.sla_skl >= 20)
						usr.verbs += /obj/proc/Feint
						usr << "You can now use Feint."
					else
						usr << "You need [20 - usr.sla_skl] more Slashing Skill to use Feint."
					if(usr.sla_skl >= 20)
						usr.verbs += /obj/proc/Parry
						usr << "You can now use Parry."
					else
						usr << "You need [20 - usr.sla_skl] more Slashing Skill to use Parry."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Slash
					usr.verbs -= /obj/proc/Stab
					usr.verbs -= /obj/proc/Feint
					usr.verbs -= /obj/proc/Parry
		}

		Steel_Broadsword
		{
			wearable = "R_hand"
			value = 55
			attack_type = "Slashing"
			icon = 'ob_swords.dmi'
			desc = "A good medium sized sword.\n Attacks:\n  Slash (0 Slashing Skill)\n  Melee (14 Slashing Skill)\n  Cleave (24 Slashing Skill)"

			md_mod   = 9 // melee damage
			mab_mod  = 9 // melee attack bonus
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
			sla_mod = 001 //slashing mod
			prc_mod = 000 //piercing mod
			bsh_mod = 000 //Slashing mod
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
					usr.verbs += /obj/proc/Slash
					usr << "You can now use Slash."
					if(usr.sla_skl >= 14)
						usr.verbs += /obj/proc/Melee
						usr << "You can now use Melee."
					else
						usr << "You need [14 - usr.sla_skl] more Slashing Skill to use Melee."
					if(usr.sla_skl >= 24)
						usr.verbs += /obj/proc/Cleave
						usr << "You can now use Cleave."
					else
						usr << "You need [24 - usr.sla_skl] more Slashing Skill to use Cleave."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Slash
					usr.verbs -= /obj/proc/Melee
					usr.verbs -= /obj/proc/Cleave
		}

		Ember_Sword
		{
			wearable = "R_hand"
			value = 65
			attack_type = "Slashing"
			icon = 'at_sword.dmi'
			desc = "A weak firey weapon.\n Attacks:\n  Slash (0 Slashing Skill)\n  Melee (14 Slashing Skill)\n  Temper Weapon (30 Fire Magic Skill)"

			md_mod   = 9 // melee damage
			mab_mod  = 007 // melee attack bonus
			mad_mod  = 002 // melee attack dodge
			rd_mod   = 000 // Ranged Damage Bonus
			rab_mod  = 000 // Ranged attack bonus
			rad_mod  = 000 // Ranged attack dodge
			mgd_mod  = 003 // Magic Damage
			mgab_mod = 000 // Magic attack bonus
			mgad_mod = 000 // Magic attack dodge
			pdr_mod  = 000 // melee damage resistance
			mgdr_mod = 001 // magic damage resistance

			km_mod = 000 // karma modifier
			ap_mod = 000 // action points
			hp_mod = 000 // hit points
			mp_mod = 000 // mana points

			hth_mod = 001 //hand to hand mod
			sla_mod = 000 //slashing mod
			prc_mod = 000 //piercing mod
			bsh_mod = 000 //Slashing mod
			thw_mod = 000 //throwing mod
			smg_mod = 000 //small gun mod
			bgg_mod = 000 //big gun mod

			fire_mod = 003 //fire magic mod
			erth_mod = -2  //earth magic mod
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
					usr.verbs += /obj/proc/Slash
					usr << "You can now use Slash."
					if(usr.sla_skl >= 14)
						usr.verbs += /obj/proc/Melee
						usr << "You can now use Melee."
					else
						usr << "You need [14 - usr.sla_skl] more Slashing Skill to use Melee."
					if(usr.fire_skl >= 30)
						usr.verbs += /obj/proc/Temper_Weapon
						usr << "You can now use Temper Weapon."
					else
						usr << "You need [30 - usr.fire_skl] more Fire Magic Skill to use Temper Weapon."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Slash
					usr.verbs -= /obj/proc/Melee
					usr.verbs -= /obj/proc/Temper_Weapon
		}

		Steel_Axe
		{
			wearable = "R_hand"
			value = 70
			attack_type = "Slashing"
			icon = 'ob_axes.dmi'
			desc = "A large steel Axe.\n Attacks:\n  Slash (10 Slashing Skill)\n  Melee (20 Slashing Skill)\n  Cleave (30 Slashing Skill)"

			md_mod   = 017 // melee damage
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
			bsh_mod = 000 //Slashing mod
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
					if(usr.sla_skl >= 10)
						usr.verbs += /obj/proc/Slash
						usr << "You can now use Slash."
					else
						usr << "You need [10 - usr.sla_skl] more Slashing Skill to use Slash."
					if(usr.sla_skl >= 20)
						usr.verbs += /obj/proc/Melee
						usr << "You can now use Melee."
					else
						usr << "You need [20 - usr.sla_skl] more Slashing Skill to use Melee."
					if(usr.sla_skl >= 30)
						usr.verbs += /obj/proc/Cleave
						usr << "You can now use Cleave."
					else
						usr << "You need [30 - usr.sla_skl] more Slashing Skill to use Cleave."
				RemoveVerbs()
					usr.verbs -= /obj/proc/Slash
					usr.verbs -= /obj/proc/Melee
					usr.verbs -= /obj/proc/Cleave
		}
	}
}
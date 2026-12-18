obj
{
	proc

	ammo
	{
		Hollow_Point_Rounds
			wearable = "misc"
			value = 25
			attack_type = "Misc"
			icon = 'ob_gunammo.dmi'
			desc = "More damage, less accuracy."

			md_mod   = 000 // melee damage
			mab_mod  = 000 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 10 // Ranged Damage Bonus
			rab_mod  = -5 // Ranged attack bonus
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

				RemoveVerbs()

		Armor_Piercing_Rounds
			wearable = "misc"
			value = 25
			attack_type = "Misc"
			icon = 'ob_gunammo.dmi'
			desc = "More accuracy, less damage."

			md_mod   = 000 // melee damage
			mab_mod  = 000 // melee attack bonus
			mad_mod  = 000 // melee attack dodge
			rd_mod   = 000 // Ranged Damage Bonus
			rab_mod  = -5 // Ranged attack bonus
			rad_mod  = 10 // Ranged attack dodge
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
			speed_mod        = -1 //speed mod
			constitution_mod = 000 //constitution mod
			intelligence_mod = 000 //intelligence mod
			luck_mod         = 000 //luck mod

			proc
				AddVerbs()

				RemoveVerbs()
	}
}
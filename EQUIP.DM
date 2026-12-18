// all the equipable slots for items
mob
{
	var
	{
		R_hand  //monsters need to hold weapons also
		L_hand  //monsters need to hold weapons also
	}

	pc
	{
		var
		{
			head
			arms
			hands
			chest
			legs
			feet
			//R_hand  //Given to all mobs
			//L_hand  //Given to all mobs
			misc_1
			misc_2
			misc_3
			misc_4
		}
	}
}


//needed for two-handed weapons
//players should NEVER be able to
//manipulate this object.
obj
	second_hand
		icon = 'ob_hand.dmi'
		wearable = "not"

		proc
			AddVerbs()

			RemoveVerbs()

// object modifiers
//Blank object
obj
{
	var
	{
		wearable
		value
		attack_type

		md_mod   = 0 // melee damage
		mab_mod  = 0 // melee attack bonus
		mad_mod  = 0 // melee attack dodge
		rd_mod   = 0 // Ranged Damage Bonus
		rab_mod  = 0 // Ranged attack bonus
		rad_mod  = 0 // Ranged attack dodge
		mgd_mod  = 0 // Magic Damage
		mgab_mod = 0 // Magic attack bonus
		mgad_mod = 0 // Magic attack dodge
		pdr_mod  = 0 // melee damage resistance
		mgdr_mod = 0 // magic damage resistance

		km_mod = 0 // karma modifier
		ap_mod = 0 // action points
		hp_mod = 0 // hit points
		mp_mod = 0 // mana points

		hth_mod = 0 //hand to hand mod
		sla_mod = 0 //slashing mod
		prc_mod = 0 //piercing mod
		bsh_mod = 0 //bashing mod
		thw_mod = 0 //throwing mod
		smg_mod = 0 //small gun mod
		bgg_mod = 0 //big gun mod

		fire_mod = 0 //fire magic mod
		erth_mod = 0 //earth magic mod
		watr_mod = 0 //water magic mod
		wind_mod = 0 //wind magic mod
		dark_mod = 0 //dark magic mod
		whte_mod = 0 //light magic mod

		ap_regen_mod = 0 //Action point regeneration mod
		hp_regen_mod = 0 //healtn point regeneration mod
		mp_regen_mod = 0 //magic point regeneration mod

		strength_mod = 0     //strength mod
		speed_mod = 0        //speed mod
		constitution_mod = 0 //constitution mod
		intelligence_mod = 0 //intelligence mod
		luck_mod = 0         //luck mod
	}

	//The Object of nothing
	//used for shopping "I'll buy nothing"
	Nothing
		value = -1
}
// The following if chain moves through the mods on the object being equiped
// equipable location
mob
{
	pc
	{
		proc
		{
			//When Equiping an object
			equip_mod(obj/I)
			{
				src << "You equip [I]. ([I.wearable])"

				//INCREASE
				//skills
				if (I.md_mod > 0)
					src.md += I.md_mod // melee damage
					src << "Your Melee Damage increases by <font color=green>[I.md_mod]</font>"
				if (I.mab_mod > 0)
					src.mab += I.mab_mod // melee attack bonus
					src << "Your Melee Accuracy increases by <font color=green>[I.mab_mod]</font>"
				if (I.mad_mod > 0)
					src.mad += I.mad_mod // melee attack dodge
					src << "Your Melee Evasion increases by <font color=green>[I.mad_mod]</font>"
				if (I.rd_mod > 0)
					src.rd += I.rd_mod // ranged damage
					src << "Your Ranged Damage increases by <font color=green>[I.rd_mod]</font>"
				if (I.rab_mod > 0)
					src.rab += I.rab_mod // ranged attack bonus
					src << "Your Ranged Accuracy increases by <font color=green>[I.rab_mod]</font>"
				if (I.rad_mod > 0)
					src.rad += I.rad_mod // ranged attack dodge
					src << "Your Ranged Evasion increases by<font color=green>[I.rad_mod]</font>"
				if (I.mgd_mod > 0)
					src.mgd += I.mgd_mod // magic damage
					src << "Your Magic Damage increases by <font color=green>[I.mgd_mod]</font>"
				if (I.mgab_mod > 0)
					src.mgab += I.mgab_mod // magic attack bonus
					src << "Your Magic Accuracy increases by <font color=green>[I.mgab_mod]</font>"
				if (I.mgad_mod > 0)
					src.mgad += I.mgad_mod // magic attack dodge
					src << "Your Magic Attack Dodge chagnes by  <font color=green>[I.mgad_mod]</font>"
				if (I.pdr_mod > 0)
					src.pdr += I.pdr_mod // physical damage resistance
					src << "Your Physical Damage Resistance increases by <font color=green>[I.pdr_mod]</font>"
				if (I.mgdr_mod > 0)
					src.mgdr += I.mgdr_mod // Magic damage resistance
					src << "Your Magic Damage Resistance increases by <font color=green>[I.mgdr_mod]</font>"
				if (I.km_mod > 0)
					src.km += I.km_mod // Karma modifier
					src << "Your Karma Modifier increases by <font color=green>[I.km_mod]</font>"
				if (I.ap_mod > 0)
					src.ap += I.ap_mod // action points
					src << "Your Max Action Points increases by <font color=green>[I.ap_mod]</font>"
				if (I.hp_mod > 0)
					src.hp += I.hp_mod // hit points
					src << "Your Max Hit Points increases by <font color=green>[I.hp_mod]</font>"
				if (I.mp_mod > 0)
					src.mp += I.mp_mod // Mana points
					src << "Your Max Mana Points increases by <font color=green>[I.mp_mod]</font>"
				//WEAPON SKILLS
				if (I.hth_mod > 0)
					src.hth_skl += I.hth_mod //hand to hand
					src << "Your Hand-to-Hand weapon skill increases by <font color=green>[I.hth_mod]</font>"
				if (I.sla_mod > 0)
					src.sla_skl += I.sla_mod //slashing mod
					src << "Your Slashing weapon skill increases by <font color=green>[I.sla_mod]</font>"
				if (I.prc_mod > 0)
					src.prc_skl += I.prc_mod //piercing mod
					src << "Your Piercing weapon skill increases by <font color=green>[I.prc_mod]</font>"
				if (I.bsh_mod > 0)
					src.bsh_skl += I.bsh_mod //bashing mod
					src << "Your Bashing weapon skill increases by <font color=green>[I.bsh_mod]</font>"
				if (I.thw_mod > 0)
					src.thw_skl += I.thw_mod //throwing mod
					src << "Your Throwing weapon skill increases by <font color=green>[I.thw_mod]</font>"
				if (I.smg_mod > 0)
					src.smg_skl += I.smg_mod //small gun mod
					src << "Your Small Guns weapon skill increases by <font color=green>[I.smg_mod]</font>"
				if (I.bgg_mod > 0)
					src.bgg_skl += I.bgg_mod //big gun mod
					src << "Your Big Guns weapon skill increases by <font color=green>[I.bgg_mod]</font>"
				//MAGIC SKILLS
				if (I.fire_mod > 0)
					src.fire_skl += I.fire_mod //fire magic mod
					src << "Your Fire magic skill increases by <font color=green>[I.fire_mod]</font>"
				if (I.erth_mod > 0)
					src.erth_skl += I.erth_mod //earth magic mod
					src << "Your Earth magic skill increases by <font color=green>[I.erth_mod]</font>"
				if (I.watr_mod > 0)
					src.watr_skl += I.watr_mod //water magic mod
					src << "Your Water magic skill increases by <font color=green>[I.watr_mod]</font>"
				if (I.wind_mod > 0)
					src.wind_skl += I.wind_mod //wind magic mod
					src << "Your Wind magic skill increases by <font color=green>[I.wind_mod]</font>"
				if (I.dark_mod > 0)
					src.dark_skl += I.dark_mod //dark magic mod
					src << "Your Dark magic skill increases by <font color=green>[I.dark_mod]</font>"
				if (I.whte_mod > 0)
					src.whte_skl += I.whte_mod //light magic mod
					src << "Your White magic skill increases by <font color=green>[I.whte_mod]</font>"
				//REGENS
				if (I.ap_regen_mod > 0)
					src.ap_regen += I.ap_regen_mod //Action point regeneration mod
					src << "Your Action point regeneration increases by <font color=green>[I.ap_regen_mod]</font>"
				if (I.hp_regen_mod > 0)
					src.hp_regen += I.hp_regen_mod //healtn point regeneration mod
					src << "Your Hit point regeneration increases by <font color=green>[I.hp_regen_mod]</font>"
				if (I.mp_regen_mod > 0)
					src.mp_regen += I.mp_regen_mod //magic point regeneration mod
					src << "Your Magic point regeneration increases by <font color=green>[I.mp_regen_mod]</font>"
				//Attributes
				if (I.strength_mod > 0)
					src.strength += I.strength_mod //strength mod
					src << "Your Strength increases by <font color=green>[I.strength_mod]</font>"
				if (I.speed_mod > 0)
					src.speed += I.speed_mod //speed mod
					src << "Your Speed increases by <font color=green>[I.speed_mod]</font>"
				if (I.constitution_mod > 0)
					src.constitution += I.constitution_mod //constitution mod
					src << "Your Constitution increases by <font color=green>[I.constitution_mod]</font>"
				if (I.intelligence_mod > 0)
					src.intelligence += I.intelligence_mod //intelligence mod
					src << "Your Intelligence increases by <font color=green>[I.intelligence_mod]</font>"
				if (I.luck_mod > 0)
					src.luck += I.luck_mod //luck mod
					src << "Your Luck increases by <font color=green>[I.luck_mod]</font>"

				//DECREASE
				//Skills
				if (I.md_mod < 0)
					src.md += I.md_mod // melee damage
					src << "Your Melee Damage decreases by <font color=red>[-I.md_mod]</font>"
				if (I.mab_mod < 0)
					src.mab += I.mab_mod // melee attack bonus
					src << "Your Melee Accuracy decreases by <font color=red>[-I.mab_mod]</font>"
				if (I.mad_mod < 0)
					src.mad += I.mad_mod // melee attack dodge
					src << "Your Melee Evasion decreases by <font color=red>[-I.mad_mod]</font>"
				if (I.rd_mod < 0)
					src.rd += I.rd_mod // ranged damage
					src << "Your Ranged Damage decreases by <font color=red>[-I.rd_mod]</font>"
				if (I.rab_mod < 0)
					src.rab += I.rab_mod // ranged attack bonus
					src << "Your Ranged Accuracy decreases by <font color=red>[-I.rab_mod]</font>"
				if (I.rad_mod < 0)
					src.rad += I.rad_mod // ranged attack dodge
					src << "Your Ranged Evasion decreases by<font color=red>[-I.rad_mod]</font>"
				if (I.mgd_mod < 0)
					src.mgd += I.mgd_mod // magic damage
					src << "Your Magic Damage decreases by <font color=red>[-I.mgd_mod]</font>"
				if (I.mgab_mod < 0)
					src.mgab += I.mgab_mod // magic attack bonus
					src << "Your Magic Accuracy decreases by <font color=red>[-I.mgab_mod]</font>"
				if (I.mgad_mod < 0)
					src.mgad += I.mgad_mod // magic attack dodge
					src << "Your Magic Attack Dodge chagnes by  <font color=red>[-I.mgad_mod]</font>"
				if (I.pdr_mod < 0)
					src.pdr += I.pdr_mod // physical damage resistance
					src << "Your Physical Damage Resistance decreases by <font color=red>[-I.pdr_mod]</font>"
				if (I.mgdr_mod < 0)
					src.mgdr += I.mgdr_mod // Magic damage resistance
					src << "Your Magic Damage Resistance decreases by <font color=red>[-I.mgdr_mod]</font>"
				if (I.km_mod < 0)
					src.km += I.km_mod // Karma modifier
					src << "Your Karma Modifier decreases by <font color=red>[-I.km_mod]</font>"
				if (I.ap_mod < 0)
					src.ap += I.ap_mod // action points
					src << "Your Max Action Points decreases by <font color=red>[-I.ap_mod]</font>"
				if (I.hp_mod < 0)
					src.hp += I.hp_mod // hit points
					src << "Your Max Hit Points decreases by <font color=red>[-I.hp_mod]</font>"
				if (I.mp_mod < 0)
					src.mp += I.mp_mod // Mana points
					src << "Your Max Mana Points decreases by <font color=red>[-I.mp_mod]</font>"
				//WEAPON SKILLS
				if (I.hth_mod < 0)
					src.hth_skl += I.hth_mod //hand to hand
					src << "Your Hand-to-Hand weapon skill decreases by <font color=red>[-I.hth_mod]</font>"
				if (I.sla_mod < 0)
					src.sla_skl += I.sla_mod //slashing mod
					src << "Your Slashing weapon skill decreases by <font color=red>[-I.sla_mod]</font>"
				if (I.prc_mod < 0)
					src.prc_skl += I.prc_mod //piercing mod
					src << "Your Piercing weapon skill decreases by <font color=red>[-I.prc_mod]</font>"
				if (I.bsh_mod < 0)
					src.bsh_skl += I.bsh_mod //bashing mod
					src << "Your Bashing weapon skill decreases by <font color=red>[-I.bsh_mod]</font>"
				if (I.thw_mod < 0)
					src.thw_skl += I.thw_mod //throwing mod
					src << "Your Throwing weapon skill decreases by <font color=red>[-I.thw_mod]</font>"
				if (I.smg_mod < 0)
					src.smg_skl += I.smg_mod //small gun mod
					src << "Your Small Guns weapon skill decreases by <font color=red>[-I.smg_mod]</font>"
				if (I.bgg_mod < 0)
					src.bgg_skl += I.bgg_mod //big gun mod
					src << "Your Big Guns weapon skill decreases by <font color=red>[-I.bgg_mod]</font>"
				//MAGIC SKILLS
				if (I.fire_mod < 0)
					src.fire_skl += I.fire_mod //fire magic mod
					src << "Your Fire magic skill decreases by <font color=red>[-I.fire_mod]</font>"
				if (I.erth_mod < 0)
					src.erth_skl += I.erth_mod //earth magic mod
					src << "Your Earth magic skill decreases by <font color=red>[-I.erth_mod]</font>"
				if (I.watr_mod < 0)
					src.watr_skl += I.watr_mod //water magic mod
					src << "Your Water magic skill decreases by <font color=red>[-I.watr_mod]</font>"
				if (I.wind_mod < 0)
					src.wind_skl += I.wind_mod //wind magic mod
					src << "Your Wind magic skill decreases by <font color=red>[-I.wind_mod]</font>"
				if (I.dark_mod < 0)
					src.dark_skl += I.dark_mod //dark magic mod
					src << "Your Dark magic skill decreases by <font color=red>[-I.dark_mod]</font>"
				if (I.whte_mod < 0)
					src.whte_skl += I.whte_mod //light magic mod
					src << "Your White magic skill decreases by <font color=red>[-I.whte_mod]</font>"
				//REGENS
				if (I.ap_regen_mod < 0)
					src.ap_regen += I.ap_regen_mod //Action point regeneration mod
					src << "Your Action point regeneration decreases by <font color=red>[-I.ap_regen_mod]</font>"
				if (I.hp_regen_mod < 0)
					src.hp_regen += I.hp_regen_mod //healtn point regeneration mod
					src << "Your Hit point regeneration decreases by <font color=red>[-I.hp_regen_mod]</font>"
				if (I.mp_regen_mod < 0)
					src.mp_regen += I.mp_regen_mod //magic point regeneration mod
					src << "Your Magic point regeneration decreases by <font color=red>[-I.mp_regen_mod]</font>"
				//Attributes
				if (I.strength_mod < 0)
					src.strength += I.strength_mod //strength mod
					src << "Your Strength decreases by <font color=red>[-I.strength_mod]</font>"
				if (I.speed_mod < 0)
					src.speed += I.speed_mod //speed mod
					src << "Your Speed decreases by <font color=red>[-I.speed_mod]</font>"
				if (I.constitution_mod < 0)
					src.constitution += I.constitution_mod //constitution mod
					src << "Your Constitution decreases by <font color=red>[-I.constitution_mod]</font>"
				if (I.intelligence_mod < 0)
					src.intelligence += I.intelligence_mod //intelligence mod
					src << "Your Intelligence decreases by <font color=red>[-I.intelligence_mod]</font>"
				if (I.luck_mod < 0)
					src.luck += I.luck_mod //luck mod
					src << "Your Luck decreases by <font color=red>[-I.luck_mod]</font>"

				contents -= I
			}

			//When unequiping an object
			unequip_mod(obj/I)
			{
				//INCREASE
				//skills
				if (I.md_mod < 0)
					src.md -= I.md_mod // melee damage
					src << "Your Melee Damage increases by <font color=green>[-I.md_mod]</font>"
				if (I.mab_mod < 0)
					src.mab -= I.mab_mod // melee attack bonus
					src << "Your Melee Accuracy increases by <font color=green>[-I.mab_mod]</font>"
				if (I.mad_mod < 0)
					src.mad -= I.mad_mod // melee attack dodge
					src << "Your Melee Evasion increases by <font color=green>[-I.mad_mod]</font>"
				if (I.rd_mod < 0)
					src.rd -= I.rd_mod // ranged damage
					src << "Your Ranged Damage increases by <font color=green>[-I.rd_mod]</font>"
				if (I.rab_mod < 0)
					src.rab -= I.rab_mod // ranged attack bonus
					src << "Your Ranged Accuracy increases by <font color=green>[-I.rab_mod]</font>"
				if (I.rad_mod < 0)
					src.rad -= I.rad_mod // ranged attack dodge
					src << "Your Ranged Evasion increases by<font color=green>[-I.rad_mod]</font>"
				if (I.mgd_mod < 0)
					src.mgd -= I.mgd_mod // magic damage
					src << "Your Magic Damage increases by <font color=green>[-I.mgd_mod]</font>"
				if (I.mgab_mod < 0)
					src.mgab -= I.mgab_mod // magic attack bonus
					src << "Your Magic Accuracy increases by <font color=green>[-I.mgab_mod]</font>"
				if (I.mgad_mod < 0)
					src.mgad -= I.mgad_mod // magic attack dodge
					src << "Your Magic Attack Dodge chagnes by  <font color=green>[-I.mgad_mod]</font>"
				if (I.pdr_mod < 0)
					src.pdr -= I.pdr_mod // physical damage resistance
					src << "Your Physical Damage Resistance increases by <font color=green>[-I.pdr_mod]</font>"
				if (I.mgdr_mod < 0)
					src.mgdr -= I.mgdr_mod // Magic damage resistance
					src << "Your Magic Damage Resistance increases by <font color=green>[-I.mgdr_mod]</font>"
				if (I.km_mod < 0)
					src.km -= I.km_mod // Karma modifier
					src << "Your Karma Modifier increases by <font color=green>[-I.km_mod]</font>"
				if (I.ap_mod < 0)
					src.ap -= I.ap_mod // action points
					src << "Your Max Action Points increases by <font color=green>[-I.ap_mod]</font>"
				if (I.hp_mod < 0)
					src.hp -= I.hp_mod // hit points
					src << "Your Max Hit Points increases by <font color=green>[-I.hp_mod]</font>"
				if (I.mp_mod < 0)
					src.mp -= I.mp_mod // Mana points
					src << "Your Max Mana Points increases by <font color=green>[-I.mp_mod]</font>"
				//WEAPON SKILLS
				if (I.hth_mod < 0)
					src.hth_skl -= I.hth_mod //hand to hand
					src << "Your Hand-to-Hand weapon skill increases by <font color=green>[-I.hth_mod]</font>"
				if (I.sla_mod < 0)
					src.sla_skl -= I.sla_mod //slashing mod
					src << "Your Slashing weapon skill increases by <font color=green>[-I.sla_mod]</font>"
				if (I.prc_mod < 0)
					src.prc_skl -= I.prc_mod //piercing mod
					src << "Your Piercing weapon skill increases by <font color=green>[-I.prc_mod]</font>"
				if (I.bsh_mod < 0)
					src.bsh_skl -= I.bsh_mod //bashing mod
					src << "Your Bashing weapon skill increases by <font color=green>[-I.bsh_mod]</font>"
				if (I.thw_mod < 0)
					src.thw_skl -= I.thw_mod //throwing mod
					src << "Your Throwing weapon skill increases by <font color=green>[-I.thw_mod]</font>"
				if (I.smg_mod < 0)
					src.smg_skl -= I.smg_mod //small gun mod
					src << "Your Small Guns weapon skill increases by <font color=green>[-I.smg_mod]</font>"
				if (I.bgg_mod < 0)
					src.bgg_skl -= I.bgg_mod //big gun mod
					src << "Your Big Guns weapon skill increases by <font color=green>[-I.bgg_mod]</font>"
				//MAGIC SKILLS
				if (I.fire_mod < 0)
					src.fire_skl -= I.fire_mod //fire magic mod
					src << "Your Fire magic skill increases by <font color=green>[-I.fire_mod]</font>"
				if (I.erth_mod < 0)
					src.erth_skl -= I.erth_mod //earth magic mod
					src << "Your Earth magic skill increases by <font color=green>[-I.erth_mod]</font>"
				if (I.watr_mod < 0)
					src.watr_skl -= I.watr_mod //water magic mod
					src << "Your Water magic skill increases by <font color=green>[-I.watr_mod]</font>"
				if (I.wind_mod < 0)
					src.wind_skl -= I.wind_mod //wind magic mod
					src << "Your Wind magic skill increases by <font color=green>[-I.wind_mod]</font>"
				if (I.dark_mod < 0)
					src.dark_skl -= I.dark_mod //dark magic mod
					src << "Your Dark magic skill increases by <font color=green>[-I.dark_mod]</font>"
				if (I.whte_mod < 0)
					src.whte_skl -= I.whte_mod //light magic mod
					src << "Your White magic skill increases by <font color=green>[-I.whte_mod]</font>"
				//REGENS
				if (I.ap_regen_mod < 0)
					src.ap_regen -= I.ap_regen_mod //Action point regeneration mod
					src << "Your Action point regeneration increases by <font color=green>[-I.ap_regen_mod]</font>"
				if (I.hp_regen_mod < 0)
					src.hp_regen -= I.hp_regen_mod //healtn point regeneration mod
					src << "Your Hit point regeneration increases by <font color=green>[-I.hp_regen_mod]</font>"
				if (I.mp_regen_mod < 0)
					src.mp_regen -= I.mp_regen_mod //magic point regeneration mod
					src << "Your Magic point regeneration increases by <font color=green>[-I.mp_regen_mod]</font>"
				//Attributes
				if (I.strength_mod < 0)
					src.strength -= I.strength_mod //strength mod
					src << "Your Strength increases by <font color=green>[-I.strength_mod]</font>"
				if (I.speed_mod < 0)
					src.speed -= I.speed_mod //speed mod
					src << "Your Speed increases by <font color=green>[-I.speed_mod]</font>"
				if (I.constitution_mod < 0)
					src.constitution -= I.constitution_mod //constitution mod
					src << "Your Constitution increases by <font color=green>[-I.constitution_mod]</font>"
				if (I.intelligence_mod < 0)
					src.intelligence -= I.intelligence_mod //intelligence mod
					src << "Your Intelligence increases by <font color=green>[-I.intelligence_mod]</font>"
				if (I.luck_mod < 0)
					src.luck -= I.luck_mod //luck mod
					src << "Your Luck increases by <font color=green>[-I.luck_mod]</font>"

				//DECREASE
				//Skills
				if (I.md_mod > 0)
					src.md -= I.md_mod // melee damage
					src << "Your Melee Damage decreases by <font color=red>[I.md_mod]</font>"
				if (I.mab_mod > 0)
					src.mab -= I.mab_mod // melee attack bonus
					src << "Your Melee Accuracy decreases by <font color=red>[I.mab_mod]</font>"
				if (I.mad_mod > 0)
					src.mad -= I.mad_mod // melee attack dodge
					src << "Your Melee Evasion decreases by <font color=red>[I.mad_mod]</font>"
				if (I.rd_mod > 0)
					src.rd -= I.rd_mod // ranged damage
					src << "Your Ranged Damage decreases by <font color=red>[I.rd_mod]</font>"
				if (I.rab_mod > 0)
					src.rab -= I.rab_mod // ranged attack bonus
					src << "Your Ranged Accuracy decreases by <font color=red>[I.rab_mod]</font>"
				if (I.rad_mod > 0)
					src.rad -= I.rad_mod // ranged attack dodge
					src << "Your Ranged Evasion decreases by<font color=red>[I.rad_mod]</font>"
				if (I.mgd_mod > 0)
					src.mgd -= I.mgd_mod // magic damage
					src << "Your Magic Damage decreases by <font color=red>[I.mgd_mod]</font>"
				if (I.mgab_mod > 0)
					src.mgab -= I.mgab_mod // magic attack bonus
					src << "Your Magic Accuracy decreases by <font color=red>[I.mgab_mod]</font>"
				if (I.mgad_mod > 0)
					src.mgad -= I.mgad_mod // magic attack dodge
					src << "Your Magic Attack Dodge chagnes by  <font color=red>[I.mgad_mod]</font>"
				if (I.pdr_mod > 0)
					src.pdr -= I.pdr_mod // physical damage resistance
					src << "Your Physical Damage Resistance decreases by <font color=red>[I.pdr_mod]</font>"
				if (I.mgdr_mod > 0)
					src.mgdr -= I.mgdr_mod // Magic damage resistance
					src << "Your Magic Damage Resistance decreases by <font color=red>[I.mgdr_mod]</font>"
				if (I.km_mod > 0)
					src.km -= I.km_mod // Karma modifier
					src << "Your Karma Modifier decreases by <font color=red>[I.km_mod]</font>"
				if (I.ap_mod > 0)
					src.ap -= I.ap_mod // action points
					src << "Your Max Action Points decreases by <font color=red>[I.ap_mod]</font>"
				if (I.hp_mod > 0)
					src.hp -= I.hp_mod // hit points
					src << "Your Max Hit Points decreases by <font color=red>[I.hp_mod]</font>"
				if (I.mp_mod > 0)
					src.mp -= I.mp_mod // Mana points
					src << "Your Max Mana Points decreases by <font color=red>[I.mp_mod]</font>"
				//WEAPON SKILLS
				if (I.hth_mod > 0)
					src.hth_skl -= I.hth_mod //hand to hand
					src << "Your Hand-to-Hand weapon skill decreases by <font color=red>[I.hth_mod]</font>"
				if (I.sla_mod > 0)
					src.sla_skl -= I.sla_mod //slashing mod
					src << "Your Slashing weapon skill decreases by <font color=red>[I.sla_mod]</font>"
				if (I.prc_mod > 0)
					src.prc_skl -= I.prc_mod //piercing mod
					src << "Your Piercing weapon skill decreases by <font color=red>[I.prc_mod]</font>"
				if (I.bsh_mod > 0)
					src.bsh_skl -= I.bsh_mod //bashing mod
					src << "Your Bashing weapon skill decreases by <font color=red>[I.bsh_mod]</font>"
				if (I.thw_mod > 0)
					src.thw_skl -= I.thw_mod //throwing mod
					src << "Your Throwing weapon skill decreases by <font color=red>[I.thw_mod]</font>"
				if (I.smg_mod > 0)
					src.smg_skl -= I.smg_mod //small gun mod
					src << "Your Small Guns weapon skill decreases by <font color=red>[I.smg_mod]</font>"
				if (I.bgg_mod > 0)
					src.bgg_skl -= I.bgg_mod //big gun mod
					src << "Your Big Guns weapon skill decreases by <font color=red>[I.bgg_mod]</font>"
				//MAGIC SKILLS
				if (I.fire_mod > 0)
					src.fire_skl -= I.fire_mod //fire magic mod
					src << "Your Fire magic skill decreases by <font color=red>[I.fire_mod]</font>"
				if (I.erth_mod > 0)
					src.erth_skl -= I.erth_mod //earth magic mod
					src << "Your Earth magic skill decreases by <font color=red>[I.erth_mod]</font>"
				if (I.watr_mod > 0)
					src.watr_skl -= I.watr_mod //water magic mod
					src << "Your Water magic skill decreases by <font color=red>[I.watr_mod]</font>"
				if (I.wind_mod > 0)
					src.wind_skl -= I.wind_mod //wind magic mod
					src << "Your Wind magic skill decreases by <font color=red>[I.wind_mod]</font>"
				if (I.dark_mod > 0)
					src.dark_skl -= I.dark_mod //dark magic mod
					src << "Your Dark magic skill decreases by <font color=red>[I.dark_mod]</font>"
				if (I.whte_mod > 0)
					src.whte_skl -= I.whte_mod //light magic mod
					src << "Your White magic skill decreases by <font color=red>[I.whte_mod]</font>"
				//REGENS
				if (I.ap_regen_mod > 0)
					src.ap_regen -= I.ap_regen_mod //Action point regeneration mod
					src << "Your Action point regeneration decreases by <font color=red>[I.ap_regen_mod]</font>"
				if (I.hp_regen_mod > 0)
					src.hp_regen -= I.hp_regen_mod //healtn point regeneration mod
					src << "Your Hit point regeneration decreases by <font color=red>[I.hp_regen_mod]</font>"
				if (I.mp_regen_mod > 0)
					src.mp_regen -= I.mp_regen_mod //magic point regeneration mod
					src << "Your Magic point regeneration decreases by <font color=red>[I.mp_regen_mod]</font>"
				//Attributes
				if (I.strength_mod > 0)
					src.strength -= I.strength_mod //strength mod
					src << "Your Strength decreases by <font color=red>[I.strength_mod]</font>"
				if (I.speed_mod > 0)
					src.speed -= I.speed_mod //speed mod
					src << "Your Speed decreases by <font color=red>[I.speed_mod]</font>"
				if (I.constitution_mod > 0)
					src.constitution -= I.constitution_mod //constitution mod
					src << "Your Constitution decreases by <font color=red>[I.constitution_mod]</font>"
				if (I.intelligence_mod > 0)
					src.intelligence -= I.intelligence_mod //intelligence mod
					src << "Your Intelligence decreases by <font color=red>[I.intelligence_mod]</font>"
				if (I.luck_mod > 0)
					src.luck -= I.luck_mod //luck mod
					src << "Your Luck decreases by <font color=red>[I.luck_mod]</font>"

			}
		}

		verb
		{
			Equip()
			{
				var
					help_text = "What would you like to equip?"
					prompt_title = "Equip"
					obj/I = input(prompt_title, help_text, null) in contents

				if(I == null)
					src << "You have nothing to equip."

				else
					switch(I.wearable)
					{
						if (null)
							src << "[I] cannot be equipped."

						if("both")
							if (src.R_hand != null)
								src << "You must first unequip your [src.R_hand] to equip [I]. (Right Hand)"
								return 1

							if (src.L_hand != null)
								src << "You must first unequip your [src.L_hand] to equip [I]. (Left Hand)"
								return 1

							src.R_hand = I
							src.equip_mod(I)
							I:AddVerbs()
							src.attack_type = I.attack_type

							src.L_hand = new/obj/second_hand



						if("ambi")
						{
							var
								ambi_text = "What would you like to equip?"
								list/hands = list("Left Hand","Right Hand")
								ambi_title = "Equip"
								hand = input(ambi_title, ambi_text, null) in hands
							if (hand == "Right Hand")
								if (src.R_hand == null)
									src.R_hand = I
									src.equip_mod(I)
									I:AddVerbs()
									src.attack_type = I.attack_type
								else
									src << "You must first unequip your [src.R_hand] to equip [I]. (Right Hand)"

							if (hand == "Left Hand")
								if (src.L_hand == null)
									src.L_hand = I
									src.equip_mod(I)
									I:AddVerbs()
								else
									src << "You must first unequip your [src.L_hand] to equip [I]. (Left Hand)"
						}

						if ("misc")
							if (src.misc_1 == null)
								src.misc_1 = I
							else if (src:misc_2 == null)
								src.misc_2 = I
							else if (src:misc_3 == null)
								src.misc_3 = I
							else if (src:misc_4 == null)
								src.misc_4 = I
							else
								src << "You have no free miscellaneous slots to equip [I]. (Misc)"
								return 1

							src:equip_mod(I)
							I:AddVerbs()

						if ("head")
							if (src.head == null)
								src.head = I
								src.equip_mod(I)
								I:AddVerbs()
							else
								src << "You must first unequip your [src.head] to equip [I]. (Head)"

						if ("arms")
							if (src.arms == null)
								src.arms = I
								src.equip_mod(I)
								I:AddVerbs()
							else
								src << "You must first unequip your [src.arms] to equip [I]. (Arms)"

						if ("hands")
							if (src.hands == null)
								src.hands = I
								src.equip_mod(I)
								I:AddVerbs()
							else
								src << "You must first unequip your [src.hands] to equip [I]. (Hands)"

						if ("chest")
							if (src.chest == null)
								src.chest = I
								src.equip_mod(I)
								I:AddVerbs()
							else
								src << "You must first unequip your [src.chest] to equip [I]. (Chest)"

						if ("legs")
							if (src.legs == null)
								src.legs = I
								src.equip_mod(I)
								I:AddVerbs()
							else
								src << "You must first unequip your [src.legs] to equip [I]. (Legs)"

						if ("feet")
							if (src.feet == null)
								src.feet = I
								src.equip_mod(I)
								I:AddVerbs()
							else
								src << "You must first unequip your [src.feet] to equip [I]. (Feet)"

						if ("R_hand")
							if (src.R_hand == null)
								src.R_hand = I
								src.equip_mod(I)
								I:AddVerbs()
								src.attack_type = I.attack_type
							else
								src << "You must first unequip your [src.R_hand] to equip [I]. (Right Hand)"

						if ("L_hand")
							if (src.L_hand == null)
								src.L_hand = I
								src.equip_mod(I)
								I:AddVerbs()
							else
								src << "You must first unequip your [src.L_hand] to equip [I]. (Left Hand)"
					}
			}

			Unequip()
			{
				var
					list
						equipped = list(src.head,src.arms,src.hands,src.chest,src.legs,src.feet,src.R_hand,src.L_hand,src.misc_1,src.misc_2,src.misc_3,src.misc_4)
					help_text = "What would you like to unequip?"
					prompt_title = "Unequip"

					obj/I = input(prompt_title, help_text, null) in equipped

				if(I == null)
					src << "You have nothing to unequip."
				else
					switch(I.wearable)
						if ("not")  //Players can't unequip their second hand...
							src << "Unequip the Two Handed Weapon"
							return 1

						if ("both")
							src.R_hand = null
							src.L_hand = null

							if (I == src.R_hand)
								src.R_hand = null

							if (I == usr:L_hand)
								src.L_hand = null

						if ("ambi")
							if (I == src.R_hand)
								if (src.R_hand == null)
									src << "Your Right Hand is empty."
									return 1
								else
									src.R_hand = null
									src.attack_type = "Hand To Hand"

							else if (I == src.L_hand)
								if (src.L_hand == null)
									src << "Your Left Hand is empty."
									return 1
								else
									src.L_hand = null

						if ("head")		src.head = null
						if ("arms")		src.arms = null
						if ("hands")	src.hands = null
						if ("chest")	src.chest = null
						if ("legs")		src.legs = null
						if ("feet")		src.feet = null
						if ("R_hand")
							src.R_hand = null
							src.attack_type = "Hand To Hand"
						if ("L_hand")
							src.L_hand = null
						if ("misc")
							if (I == src.misc_1)
								src.misc_1 = null
							else if (I == src.misc_2)
								src.misc_2 = null
							else if (I == src.misc_3)
								src.misc_3 = null
							else if (I == src.misc_4)
								src.misc_4 = null

					src << "You unequip [I]"

					src.unequip_mod(I)
					I:RemoveVerbs()
					src.contents += I
			}

			Unequip_All()
			{
				var
					list
						equipped = list(src.head,src.arms,src.hands,src.chest,src.legs,src.feet,src.R_hand,src.L_hand,src.misc_1,src.misc_2,src.misc_3,src.misc_4)
					obj/I
					K = 0//do keep track if something was unequipped

				for(I in equipped)
					K++

					switch(I.wearable)
						if ("not")
							//Do nothing
						if ("both")
							src.R_hand = null
							src.L_hand = null

						if ("ambi")
							if (I == src.R_hand)
								if (src.R_hand == null)
									//Do nothing
								else
									src.R_hand = null
									src.attack_type = "Hand To Hand"

							else if (I == src.L_hand)
								if (src.L_hand == null)
									//Do nothing
								else
									src.L_hand = null

						if ("head")		src.head = null
						if ("arms")		src.arms = null
						if ("hands")	src.hands = null
						if ("chest")	src.chest = null
						if ("legs")		src.legs = null
						if ("feet")		src.feet = null
						if ("R_hand")
							src.R_hand = null
							src.attack_type = "Hand To Hand"
						if ("L_hand")	src.L_hand = null
						if ("misc")
							if (I == src.misc_1)
								src.misc_1 = null
							else if (I == src.misc_2)
								src.misc_2 = null
							else if (I == src.misc_3)
								src.misc_3 = null
							else if (I == src.misc_4)
								src.misc_4 = null

					if(!"not")
						src << "You unequip [I]"
					src.unequip_mod(I)
					I:RemoveVerbs()
					I.Move(src)

				if(K == 0)
					src << "You have nothing to unequip."
			}
		}
	}
}

obj
{
	verb
	{
		Get()
		{
			set src in oview(2)
			usr << "You pick up the [src]"
			Move(usr)
		}

		Drop()
		{
			usr << "You drop your [src]"
			Move(usr.loc)
		}

		Examine()
		{
			usr << desc
		}
	}
}
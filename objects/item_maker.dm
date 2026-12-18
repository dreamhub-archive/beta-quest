obj
	blank
		New(wearable,value,attack_type,icon,desc,md_mod,mab_mod,rd_mod,rab_mod,mgd_mod,mgad_mod,pdr_mod,mgdr_mod,km_mod,ap_mod,hp_mod,hth_mod,sla_mod,prc_mod,bsh_mod,thw_mod,smg_mod,bgg_mod,fire_mod,erth_mod,watr_mod,wind_mod,dark_mod,whte_mod,ap_regen_mod,hp_regen_mod,strength_mod,speed_mod,constitution_mod,intelligence_mod,luck_mod)
			wearable = wearable
			value = text2num(value)
			attack_type = attack_type
			icon = icon
			desc = "This is a blank item."
			md_mod   = text2num(md_mod)
			mab_mod  = text2num(mab_mod)
			mad_mod  = text2num(mad_mod)
			rd_mod   = text2num(rd_mod)
			rab_mod  = text2num(rab_mod)
			rad_mod  = text2num(rad_mod)
			mgd_mod  = text2num(mgd_mod)
			mgab_mod = text2num(mgab_mod)
			mgad_mod = text2num(mgad_mod)
			pdr_mod  = text2num(pdr_mod)
			mgdr_mod = text2num(mgdr_mod)

			km_mod = text2num(km_mod)
			ap_mod = text2num(ap_mod)
			hp_mod = text2num(hp_mod)
			mp_mod = text2num(mp_mod)

			hth_mod = text2num(hth_mod)
			sla_mod = text2num(sla_mod)
			prc_mod = text2num(prc_mod)
			bsh_mod = text2num(bsh_mod)
			thw_mod = text2num(thw_mod)
			smg_mod = text2num(smg_mod)
			bgg_mod = text2num(bgg_mod)

			fire_mod = text2num(fire_mod)
			erth_mod = text2num(erth_mod)
			watr_mod = text2num(watr_mod)
			wind_mod = text2num(wind_mod)
			dark_mod = text2num(dark_mod)
			whte_mod = text2num(whte_mod)

			ap_regen_mod = text2num(ap_regen_mod)
			hp_regen_mod = text2num(hp_regen_mod)
			mp_regen_mod = text2num(mp_regen_mod)

			strength_mod     = text2num(strength_mod)
			speed_mod        = text2num(speed_mod)
			constitution_mod = text2num(constitution_mod)
			intelligence_mod = text2num(intelligence_mod)
			luck_mod         = text2num(luck_mod)

		icon = 'ob_poops.dmi'

		proc
			AddVerbs()

			RemoveVerbs()


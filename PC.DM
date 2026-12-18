//char classes
obj
{
	DblClick()
		walk_to(usr,src,1,5)
		..()
}

mob
{
	DblClick()
		walk_to(usr,src,1,5)
		..()

	var
	{
		safe = 0 //No mob is safe by default

		//CURRTENTS
		tmp
			current_hp = 20
			current_mp = 20
			current_ap = 20
		current_gp = 0

		exp_unspent

		//ATTRIBUTES
		strength = 10
		speed = 10
		constitution = 10
		intelligence = 10
		luck = 10

		ap_regen = 0
		hp_regen = 0
		mp_regen = 0

		//SECONDARY SKILLS
		md  = 0 // melee damage (strenth + strength)
		mab = 0 // melee attack bonus (strenth + speed)
		mad = 0 // melee attack dodge (strength + luck)

		rd  = 0 // ranged damage (speed + luck)
		rab = 0 // ranged attack bonus (speed + intelligence)
		rad = 0 // ranged evasion bonus (speed + constitution)

		mgd  = 0 // magic damage (intelligence + strength)
		mgab = 0 // magic accuracy bonus (intelligence + luck)
		mgad = 0 // magic attack dodge (luck + constitution)

		pdr  = 0 // melee damage resistance (strength + constitution)
		mgdr = 0 // magic damage resistance (intelligence + constitution)
		km   = 0 // karma modifier (luck + luck)

		ap = 0 // action points (speed + speed)
		hp = 0 // hit points (constitution + constitution)
		mp = 0 // mana points (intelligence + intelligence)

		//COMBAT SKILLS
		hth_skl = 0 //hand to hand skill
		sla_skl = 0 //slashing skill
		prc_skl = 0 //piercing skill
		bsh_skl = 0 //bashing skill
		thw_skl = 0 //throwing skill
		smg_skl = 0 //small gun skill
		bgg_skl = 0 //big gun skill

		//MAGIC SKILLS
		fire_skl = 0 //fire magic skill
		erth_skl = 0 //earth magic skill
		watr_skl = 0 //water magic skill
		wind_skl = 0 //wind magic skill
		dark_skl = 0 //dark magic skill
		whte_skl = 0 //light magic skill

		level_total = 1
		level_unspent = 1
		exp_total

		attack_type

		//Discounts on attributes & skills
		//only PCs have need of this
		fire //fire magic skill discount
		erth //earth magic skill discount
		watr //water magic skill discount
		wind //wind magic skill discount
		dark //dark magic skill discount
		whte //light magic skill discount

		str //strength discount
		spd //speed discount
		con //constitution discount
		inl //intelligence discount
		lck //luck discount

		hth //hand to hand skill discount
		sla //slashing skill discount
		prc //piercing skill discount
		bsh //bashing skill discount
		thw //throwing skill discount
		smg //small gun skill discount
		bgg //big gun skill discount

		move_rate = 1
	}

	pc
	{
		verb
			Select_Dither()
				//world << "usr: [usr] src: [src]"
				//Variables for the selection for changing
				var
					list/dither = list("0%", "50%", "100%")
					dither_text = "Select An Amount of Dithering."
					dither_default = "50%"
					dither_title = "Define Macros"
					dither_pick = input(usr, dither_text, dither_title , dither_default) in dither

				switch(dither_pick)
					//User changed their mind.
					if("0%")
						sight = SEE_TURFS
						dSight = 0

						//world << src.dither.len
						for(ditherI=1, ditherI<=src.dither.len, ditherI++)
							del(src.dither[ditherI])

						dither = new()

					if("50%")
						sight = SEE_TURFS
						dSight = 50

					if("100%")
						sight &= ~SEE_TURFS
						dSight = 100

						for(ditherI=1, ditherI<=src.dither.len, ditherI++)
							del(src.dither[ditherI])

						dither = new()

		var
			show_ticks = 0
			show_meter = 0
			dSight = 50
			tmp
				list/dither = new()
				ditherI

		Move()
			if (src.current_ap >= move_rate)
				src.current_ap -= move_rate

				if(dSight == 50)
					UpdateSight() //Update the dithered sight
				return ..()

			else
				walk_to(usr,usr,0,1)
				src << "You do not have enough Action Points to move!"

		current_hp = 20
		current_mp = 20
		current_ap = 20

		level_total = 1
		level_unspent = 1

		exp_total = 100
		exp_unspent = 100
		current_gp = 100

		proc/UpdateSight()
			/*
			//Sight updating proc.  If there are opaque objects moving around, call this for mobs that
			//will have their sight blocked by it.
			*/
			for(ditherI=1, ditherI<=dither.len, ditherI++)
				del(dither[ditherI])

			dither = new()

			//client.images = null //Resets the images.
			for(var/turf/T in orange(src.loc,client.view+2) - oview(src.loc,client.view+2))
				/*
				This subtracts the turfs in view from the list of turfs that are on the screen.
				loc is used instead of src, because src's sight includes all turfs, and thus, it would
				result in an empty list.  I use client.view+2 to give a buffer, so that people moving
				at high speeds don't lose some dithers as they move (try setting it lower.  You'll see).
				*/
				var/image/I = new('Dither50.dmi',T) // Dither50.dmi is an icon that is 50% dithered.
				src.dither.Add(I)
				src << I //Send the image.

			//world << "  [src.dither.len]"

		sight=SEE_TURFS

		var
			//BASE STATS ARE USE ONLY FOR CALCULATING TRAINING COSTS
			//ATTRIBUTES
			strength_base = 10
			speed_base = 10
			constitution_base = 10
			intelligence_base = 10
			luck_base = 10

			//SECONDARY SKILLS
			md_base  = 20 // melee damage (strenth + strength)
			mab_base = 20 // melee attack bonus (strenth + speed)
			mad_base = 20 // melee attack dodge (strength + luck)

			rd_base  = 20 // ranged damage (speed + luck)
			rab_base = 20 // ranged attack bonus (speed + intelligence)
			rad_base = 20 // ranged evasion bonus (speed + constitution)

			mgd_base  = 20 // magic damage (intelligence + strength)
			mgab_base = 20 // magic accuracy bonus (intelligence + luck)
			mgad_base = 20 // magic attack dodge (luck + constitution)

			pdr_base  = 20 // melee damage resistance (strength + constitution)
			mgdr_base = 20 // magic damage resistance (intelligence + constitution)
			km_base   = 20 // karma modifier (luck + luck)

			ap_base = 20 //action points (speed + speed)
			hp_base = 20 // hit points (constitution + constitution)
			mp_base = 20 // mana points (intelligence + intelligence)

			//COMBAT SKILLS
			hth_skl_base = 20 //hand to hand skill
			sla_skl_base = 20 //slashing skill
			prc_skl_base = 20 //piercing skill
			bsh_skl_base = 20 //bashing skill
			thw_skl_base = 20 //throwing skill
			smg_skl_base = 20 //small gun skill
			bgg_skl_base = 20 //big gun skill

			//MAGIC SKILLS
			fire_skl_base = 20 //fire magic skill
			erth_skl_base = 20 //earth magic skill
			watr_skl_base = 20 //water magic skill
			wind_skl_base = 20 //wind magic skill
			dark_skl_base = 20 //dark magic skill
			whte_skl_base = 20 //light magic skill

			ap_regen_base = 0
			hp_regen_base = 0
			mp_regen_base = 0


		attack_type = "Hand To Hand"

		ch_robot
		{
			desc = "Cold Unfeeling Robot"
			icon = 'ch_robot.dmi'

			str = 1.40
			spd = 1.10
			con = 1.30
			inl = 1.15
			lck = 1.05

			hth = 1.15
			sla = 1.15
			prc = 1.15
			bsh = 1.30
			thw = 1.15
			smg = 1.35
			bgg = 1.35

			fire = 1.00
			erth = 1.00
			watr = 1.00
			wind = 1.00
			dark = 1.00
			whte = 1.00
		}

		ch_cowboy
		{
			desc = "Cowboy"
			icon = 'ch_cowboy.dmi'

			str = 1.15
			spd = 1.30
			con = 1.20
			inl = 1.20
			lck = 1.15

			hth = 1.25
			sla = 1.00
			prc = 1.00
			bsh = 1.25
			thw = 1.30
			smg = 1.40
			bgg = 1.20

			fire = 1.10
			erth = 1.00
			watr = 1.00
			wind = 1.00
			dark = 1.10
			whte = 1.00
		}

		ch_metamage
		{
			desc = "Metamage"
			icon = 'ch_metamage.dmi'

			str = 1.10
			spd = 1.10
			con = 1.20
			inl = 1.40
			lck = 1.20

			hth = 1.00
			sla = 1.00
			prc = 1.00
			bsh = 1.00
			thw = 1.00
			smg = 1.00
			bgg = 1.00

			fire = 1.30
			erth = 1.30
			watr = 1.30
			wind = 1.30
			dark = 1.40
			whte = 1.00
		}

		ch_streetfighter
		{
			desc = "Streetfighter"
			icon = 'ch_streetfighter.dmi'

			str = 1.30
			spd = 1.30
			con = 1.30
			inl = 1.05
			lck = 1.05

			hth = 1.40
			sla = 1.10
			prc = 1.10
			bsh = 1.10
			thw = 1.30
			smg = 1.00
			bgg = 1.00

			fire = 1.20
			erth = 1.00
			watr = 1.00
			wind = 1.10
			dark = 1.00
			whte = 1.20
		}

		ch_elf
		{
			desc = "Elf"
			icon = 'ch_elf.dmi'

			str = 1.05
			spd = 1.20
			con = 1.10
			inl = 1.25
			lck = 1.40

			hth = 1.00
			sla = 1.30
			prc = 1.10
			bsh = 1.10
			thw = 1.30
			smg = 1.00
			bgg = 1.00

			fire = 1.00
			erth = 1.20
			watr = 1.20
			wind = 1.10
			dark = 1.00
			whte = 1.20
		}

		ch_quaker
		{
			desc = "Quaker"
			icon = 'ch_quaker.dmi'

			str = 1.20
			spd = 1.40
			con = 1.40
			inl = 1.00
			lck = 1.00

			hth = 1.20
			sla = 1.00
			prc = 1.00
			bsh = 1.20
			thw = 1.40
			smg = 1.40
			bgg = 1.40

			fire = 1.00
			erth = 1.00
			watr = 1.00
			wind = 1.00
			dark = 1.00
			whte = 1.00
		}

		ch_vampire
		{
			desc = "Vampire"
			icon = 'ch_vampire.dmi'

			str = 1.20
			spd = 1.25
			con = 1.25
			inl = 1.25
			lck = 1.05

			hth = 1.30
			sla = 1.20
			prc = 1.20
			bsh = 1.20
			thw = 1.20
			smg = 1.00
			bgg = 1.00

			fire = 1.00
			erth = 1.10
			watr = 1.00
			wind = 1.10
			dark = 1.30
			whte = 1.00
		}

		ch_werewolf
		{
			desc = "Werewolf"
			icon = 'ch_werewolf.dmi'

			str = 1.35
			spd = 1.25
			con = 1.30
			inl = 1.10
			lck = 1.05

			hth = 1.40
			sla = 1.30
			prc = 1.00
			bsh = 1.00
			thw = 1.10
			smg = 1.00
			bgg = 1.00

			fire = 1.10
			erth = 1.20
			watr = 1.20
			wind = 1.10
			dark = 1.20
			whte = 1.00
		}

		ch_monster
		{
			desc = "Monster"
			icon = 'ch_monster.dmi'

			str = 1.40
			spd = 1.15
			con = 1.40
			inl = 1.00
			lck = 1.05

			hth = 1.20
			sla = 1.00
			prc = 1.30
			bsh = 1.10
			thw = 1.20
			smg = 1.20
			bgg = 1.30

			fire = 1.10
			erth = 1.00
			watr = 1.00
			wind = 1.00
			dark = 1.10
			whte = 1.10
		}

		ch_magicknight
		{
			desc = "Magic Knight"
			icon = 'ch_magicknight.dmi'

			str = 1.20
			spd = 1.00
			con = 1.40
			inl = 1.40
			lck = 1.00

			hth = 1.10
			sla = 1.40
			prc = 1.10
			bsh = 1.10
			thw = 1.20
			smg = 1.00
			bgg = 1.00

			fire = 1.30
			erth = 1.00
			watr = 1.00
			wind = 1.10
			dark = 1.30
			whte = 1.00
		}

		ch_catgirl
		{
			desc = "Cat Girl"
			icon = 'ch_catgirl.dmi'

			str = 1.10
			spd = 1.40
			con = 1.10
			inl = 1.00
			lck = 1.40

			hth = 1.30
			sla = 1.30
			prc = 1.00
			bsh = 1.00
			thw = 1.20
			smg = 1.00
			bgg = 1.00

			fire = 1.20
			erth = 1.30
			watr = 1.00
			wind = 1.00
			dark = 1.00
			whte = 1.30
		}

		ch_violentyouth
		{
			desc = "Violent Youth"
			icon = 'ch_violentyouth.dmi'

			str = 1.20
			spd = 1.20
			con = 1.10
			inl = 1.20
			lck = 1.30

			hth = 1.20
			sla = 1.10
			prc = 1.10
			bsh = 1.30
			thw = 1.20
			smg = 1.30
			bgg = 1.10

			fire = 1.30
			erth = 1.00
			watr = 1.00
			wind = 1.00
			dark = 1.00
			whte = 1.00
		}

		ch_madscientist
		{
			desc = "Mad Scientist"
			icon = 'ch_madscientist.dmi'

			str = 1.10
			spd = 1.10
			con = 1.40
			inl = 1.40
			lck = 1.00

			hth = 1.00
			sla = 1.00
			prc = 1.00
			bsh = 1.00
			thw = 1.10
			smg = 1.10
			bgg = 1.00

			fire = 1.30
			erth = 1.20
			watr = 1.20
			wind = 1.30
			dark = 1.10
			whte = 1.30
		}

		ch_pirate
		{
			desc = "Pirate"
			icon = 'ch_pirate.dmi'

			str = 1.20
			spd = 1.30
			con = 1.20
			inl = 1.10
			lck = 1.20

			hth = 1.20
			sla = 1.30
			prc = 1.30
			bsh = 1.00
			thw = 1.00
			smg = 1.20
			bgg = 1.00

			fire = 1.00
			erth = 1.00
			watr = 1.20
			wind = 1.20
			dark = 1.00
			whte = 1.20
		}

		ch_crazy
		{
			desc = "Crazy"
			icon = 'ch_crazy.dmi'

			str = 1.20
			spd = 1.20
			con = 1.20
			inl = 1.20
			lck = 1.20

			hth = 1.10
			sla = 1.10
			prc = 1.10
			bsh = 1.10
			thw = 1.10
			smg = 1.10
			bgg = 1.10

			fire = 1.15
			erth = 1.15
			watr = 1.15
			wind = 1.15
			dark = 1.15
			whte = 1.15
		}

		ch_superhero
		{
			desc = "Superhero"
			icon = 'ch_superhero.dmi'

			str = 1.35
			spd = 1.30
			con = 1.30
			inl = 1.05
			lck = 1.00

			hth = 1.40
			sla = 1.00
			prc = 1.00
			bsh = 1.00
			thw = 1.10
			smg = 1.20
			bgg = 1.10

			fire = 1.10
			erth = 1.10
			watr = 1.10
			wind = 1.10
			dark = 1.00
			whte = 1.40
		}

		ch_lad
		{
			icon = 'ch_lad.dmi'

			str = 1.40
			spd = 1.40
			con = 1.40
			inl = 1.40
			lck = 1.40

			hth = 1.00
			sla = 1.00
			prc = 1.00
			bsh = 1.00
			thw = 1.00
			smg = 1.00
			bgg = 1.00

			fire = 1.00
			erth = 1.00
			watr = 1.00
			wind = 1.00
			dark = 1.00
			whte = 1.00

			strength = 1
			speed = 1
			constitution = 1
			intelligence = 1
			luck = 1
		}

		ch_uber
		{
			icon = 'ch_uber.dmi'

			str = 0.70
			spd = 0.70
			con = 0.70
			inl = 0.70
			lck= 0.70

			hth = 1.00
			sla = 1.00
			prc = 1.00
			bsh = 1.00
			thw = 1.00
			smg = 1.00
			bgg = 1.00

			fire = 1.00
			erth = 1.00
			watr = 1.00
			wind = 1.00
			dark = 1.00
			whte = 1.00

			strength = 30
			speed = 30
			constitution = 30
			intelligence = 30
			luck = 30
		}
	}
}
mob
{
	monster
	{
		W1A7_Frost_Field
		{
			proc
				Death()
					W1A7_count--
					..()

			W1A7_Frost_Field_Spawner
			{
				luminosity = 0

				pdr = 999
				mgdr = 999
				hp = 999

				invisibility = 35
				density = 0
				opacity = 0

				New()
					spawn(5)
						AI()
					..()

				proc
					AI()
						while(1)
							if(W1A7_count > 20)
								sleep(900)
							else
								W1A7_count++
								var/type = pick(prob(30);"tenticle",prob(20);"wraith",prob(30);"armor",prob(10); "zombie",prob(10); "snow")
								switch(type)
									if ("tenticle")
										new/mob/monster/W1A7_Frost_Field/Blue_Tentacle(loc)
									if ("wraith")
										new/mob/monster/W1A7_Frost_Field/Ice_Wraith(loc)
									if ("armor")
										new/mob/monster/W1A7_Frost_Field/Armored_Slime(loc)
									if ("zombie")
										new/mob/monster/W1A7_Frost_Field/Frost_Zombie(loc)
									if ("snow")
										new/mob/monster/W1A7_Frost_Field/Evil_Snowman(loc)
							if(W1A7_count < 15)
								sleep(100)
							else
								sleep(900)
			}

			Blue_Tentacle  //Level 12 = +240 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_tentacle_blue.dmi'
				//Set the MOB's level
				level_total = 12
				//Set the MOB's exp value
				exp_unspent = 120

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 20  // melee damage (strenth + strength)
				mab = 20  // melee attack bonus (strenth + speed)
				mad = 20  // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 20  // ranged evasion bonus (speed + constitution)

				mgd  = 20 // magic damage (intelligence + strength)
				mgab = 20 // magic accuracy bonus (intelligence + luck)
				mgad = 20 // magic attack dodge (luck + constitution)

				pdr  = 20 // melee damage resistance (strength + constitution)
				mgdr = 20 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 10 // action points (speed + speed)
				hp   = 10 // hit points (constitution + constitution)
				mp   = 10 // mana points (intelligence + intelligence)

				dark_skl = 30
				whte_skl = 0
				watr_skl = 0
				fire_skl = 0
				erth_skl = 0
				wind_skl = 0

				attack1 = /mob/monster/proc/Slam
				attack2 = null
				spell_1 = /obj/proc/Life_Drain  //dark
				spell_2 = null

				//Custom New() proc
				New()
					//Give it full stats at creation
					current_ap = (ap + speed + speed)
					current_hp = (hp + constitution + constitution)
					current_mp = (mp + intelligence + intelligence)

					//Wait half a second and run the previous new
					..()

					//Wait half a second and then start its AI
					spawn(5) AI_melee_magic()
			}

			Ice_Wraith  //level 14 = +280 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_wraith.dmi'
				//Set the MOB's level
				level_total = 14
				//Set the MOB's exp value
				exp_unspent = 140

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 30  // melee damage (strenth + strength)
				mab = 30  // melee attack bonus (strenth + speed)
				mad = 40  // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 40  // ranged evasion bonus (speed + constitution)

				mgd  = 0 // magic damage (intelligence + strength)
				mgab = 0 // magic accuracy bonus (intelligence + luck)
				mgad = 40 // magic attack dodge (luck + constitution)

				pdr  = 20 // melee damage resistance (strength + constitution)
				mgdr = 50 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 10 // action points (speed + speed)
				hp   = 20 // hit points (constitution + constitution)
				mp   = 0 // mana points (intelligence + intelligence)

				R_hand = "Grim Hand"
				attack1 = /obj/proc/Skull_Crush
				attack2 = null
				spell_1 = null
				spell_2 = null

				//Custom New() proc
				New()
					//Give it full stats at creation
					current_ap = (ap + speed + speed)
					current_hp = (hp + constitution + constitution)
					current_mp = (mp + intelligence + intelligence)

					//Wait half a second and run the previous new
					..()

					//Wait half a second and then start its AI
					spawn(5) AI_charger()
			}

			Armored_Slime //level 12 = +240 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_armorslime.dmi'
				//Set the MOB's level
				level_total = 12
				//Set the MOB's exp value
				exp_unspent = 120

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 30  // melee damage (strenth + strength)
				mab = 30  // melee attack bonus (strenth + speed)
				mad = 30  // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 30  // ranged evasion bonus (speed + constitution)

				mgd  = 0 // magic damage (intelligence + strength)
				mgab = 0 // magic accuracy bonus (intelligence + luck)
				mgad = 30 // magic attack dodge (luck + constitution)

				pdr  = 50 // melee damage resistance (strength + constitution)
				mgdr = 20 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 0 // action points (speed + speed)
				hp   = 20 // hit points (constitution + constitution)
				mp   = 0 // mana points (intelligence + intelligence)

				attack1 = /mob/monster/proc/Slam
				attack2 = null
				spell_1 = null
				spell_2 = null

				//Custom New() proc
				New()
					//Give it full stats at creation
					current_ap = (ap + speed + speed)
					current_hp = (hp + constitution + constitution)
					current_mp = (mp + intelligence + intelligence)

					//Wait half a second and run the previous new
					..()

					//Wait half a second and then start its AI
					spawn(5) AI_charger()
			}

			Frost_Zombie //level 13 = +260 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_zombie_2.dmi'
				//Set the MOB's level
				level_total = 13
				//Set the MOB's exp value
				exp_unspent = 130

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 0  // melee damage (strenth + strength)
				mab = 0  // melee attack bonus (strenth + speed)
				mad = 0  // melee attack dodge (strength + luck)

				rd  = 20  // ranged damage (speed + luck)
				rab = 20  // ranged attack bonus (speed + intelligence)
				rad = 20  // ranged evasion bonus (speed + constitution)

				mgd  = 0 // magic damage (intelligence + strength)
				mgab = 0 // magic accuracy bonus (intelligence + luck)
				mgad = 10 // magic attack dodge (luck + constitution)

				pdr  = 0 // melee damage resistance (strength + constitution)
				mgdr = 0 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 10 // action points (speed + speed)
				hp   = 0 // hit points (constitution + constitution)
				mp   = 0 // mana points (intelligence + intelligence)

				attack1 = /obj/proc/Hurl
				attack2 = null
				spell_1 = null
				spell_2 = null

				//Custom New() proc
				New()
					//Give it full stats at creation
					current_ap = (ap + speed + speed)
					current_hp = (hp + constitution + constitution)
					current_mp = (mp + intelligence + intelligence)

					//run the previous new
					..()

					//Wait half a second and then start its AI
					spawn(5) AI_charger()
			}

			Evil_Snowman //Level 15 = +300 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_snow_ball_man.dmi'
				//Set the MOB's level
				level_total = 5
				//Set the MOB's exp value
				exp_unspent = 50

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 0  // melee damage (strenth + strength)
				mab = 0  // melee attack bonus (strenth + speed)
				mad = 40  // melee attack dodge (strength + luck)

				rd  = 50  // ranged damage (speed + luck)
				rab = 50  // ranged attack bonus (speed + intelligence)
				rad = 40  // ranged evasion bonus (speed + constitution)

				mgd  = 0 // magic damage (intelligence + strength)
				mgab = 0 // magic accuracy bonus (intelligence + luck)
				mgad = 40 // magic attack dodge (luck + constitution)

				pdr  = 20 // melee damage resistance (strength + constitution)
				mgdr = 20 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 10 // action points (speed + speed)
				hp   = 10 // hit points (constitution + constitution)
				mp   = 0 // mana points (intelligence + intelligence)

				R_hand = "Snow Ball"

				attack1 = /obj/proc/Throw
				attack2 = null
				spell_1 = null
				spell_2 = null
				min_dist = 5

				//Custom New() proc
				New()
					//Give it full stats at creation
					current_ap = (ap + speed + speed)
					current_hp = (hp + constitution + constitution)
					current_mp = (mp + intelligence + intelligence)

					//run the previous new
					..()

					//Wait half a second and then start its AI
					spawn(5) AI_slinger()
			}
		}
	}
}
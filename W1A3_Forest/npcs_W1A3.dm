mob
{
	monster
	{
		W1A3_Forest
		{
			proc
				Death()
					W1A3_count--
					..()

			W1A3_Orc_Spawner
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
							if(W1A3_count > 20)
								sleep(900)
							else
								W1A3_count++
								var/type = pick(prob(30);"bug",prob(20);"spearman",prob(30);"grunt",prob(10); "chief",prob(10); "sage")
								switch(type)
									if ("spearman")
										new/mob/monster/W1A3_Forest/goblin_spearman(loc)
									if ("grunt")
										new/mob/monster/W1A3_Forest/orc_grunt(loc)
									if ("chief")
										new/mob/monster/W1A3_Forest/orc_chief(loc)
									if ("sage")
										new/mob/monster/W1A3_Forest/orc_sage(loc)
									if ("bug")
										new/mob/monster/W1A3_Forest/giant_wood_beetle(loc)
							if(W1A3_count < 15)
								sleep(100)
							else
								sleep(900)
			}

			orc_grunt  //Level 6 = +120 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_orc_berzerker.dmi'
				//Set the MOB's level
				level_total = 6
				//Set the MOB's exp value
				exp_unspent = 60

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 10  // melee damage (strenth + strength)
				mab = 20  // melee attack bonus (strenth + speed)
				mad = 20  // melee attack dodge (strength + luck)

				rd  = 10  // ranged damage (speed + luck)
				rab = 10  // ranged attack bonus (speed + intelligence)
				rad = 20  // ranged evasion bonus (speed + constitution)

				mgd  = 0 // magic damage (intelligence + strength)
				mgab = 0 // magic accuracy bonus (intelligence + luck)
				mgad = 10 // magic attack dodge (luck + constitution)

				pdr  = 30 // melee damage resistance (strength + constitution)
				mgdr = 0 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 0 // action points (speed + speed)
				hp   = 0 // hit points (constitution + constitution)
				mp   = 0 // mana points (intelligence + intelligence)

				R_hand = "Rusty Sword"
				attack1 = /obj/proc/Slash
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

			orc_chief  //level 8 = +160 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_orc_chief_2.dmi'
				//Set the MOB's level
				level_total = 8
				//Set the MOB's exp value
				exp_unspent = 80

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 25  // melee damage (strenth + strength)
				mab = 25  // melee attack bonus (strenth + speed)
				mad = 20  // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 20  // ranged evasion bonus (speed + constitution)

				mgd  = 0 // magic damage (intelligence + strength)
				mgab = 0 // magic accuracy bonus (intelligence + luck)
				mgad = 10 // magic attack dodge (luck + constitution)

				pdr  = 30 // melee damage resistance (strength + constitution)
				mgdr = 10 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 0 // action points (speed + speed)
				hp   = 20 // hit points (constitution + constitution)
				mp   = 0 // mana points (intelligence + intelligence)

				R_hand = "Orc Axe"
				attack1 = /obj/proc/Melee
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

			orc_sage //level 7 = +140 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_orc_mage2.dmi'
				//Set the MOB's level
				level_total = 7
				//Set the MOB's exp value
				exp_unspent = 70

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 0  // melee damage (strenth + strength)
				mab = 0  // melee attack bonus (strenth + speed)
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

				ap   = 0 // action points (speed + speed)
				hp   = 0 // hit points (constitution + constitution)
				mp   = 0 // mana points (intelligence + intelligence)


				prcnt   = 0.5
				attack1 = /obj/proc/Punch
				attack2 = null
				spell_1 = /obj/proc/Heal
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
					spawn(5) AI_healer()
			}

			goblin_spearman //level 5 = +100 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_orc_2.dmi'
				//Set the MOB's level
				level_total = 5
				//Set the MOB's exp value
				exp_unspent = 50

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

				ap_regen = 5 //cost 20 skill

				R_hand = "Spear"

				attack1 = /obj/proc/Hurl
				attack2 = null
				spell_1 = null
				spell_2 = null
				min_dist = 4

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

			giant_wood_beetle //Level 5 = +100 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_ladybug.dmi'
				//Set the MOB's level
				level_total = 5
				//Set the MOB's exp value
				exp_unspent = 50

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 10  // melee damage (strenth + strength)
				mab = 10  // melee attack bonus (strenth + speed)
				mad = 10  // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 10  // ranged evasion bonus (speed + constitution)

				mgd  = 0 // magic damage (intelligence + strength)
				mgab = 0 // magic accuracy bonus (intelligence + luck)
				mgad = 10 // magic attack dodge (luck + constitution)

				pdr  = 20 // melee damage resistance (strength + constitution)
				mgdr = 20 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 0 // action points (speed + speed)
				hp   = 10 // hit points (constitution + constitution)
				mp   = 0 // mana points (intelligence + intelligence)

				attack1 = /mob/monster/proc/Bite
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
		}
	}
}
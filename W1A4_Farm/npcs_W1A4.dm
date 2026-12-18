mob
{
	monster
	{
		W1A4_Farm
		{
			proc
				Death()
					W1A4_count--
					..()

			W1A4_Farm_Spawner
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
							if(W1A4_count > 20)
								sleep(900)
							else
								W1A4_count++
								var/type = pick(prob(40);"chicken",prob(30);"pig",prob(25);"farmhand",prob(5); "killbot")
								switch(type)
									if ("chicken")
										new/mob/monster/W1A4_Farm/Chicken_Mc_Evil(loc)
									if ("pig")
										new/mob/monster/W1A4_Farm/Deviled_Ham(loc)
									if ("farmhand")
										new/mob/monster/W1A4_Farm/Farm_Hand(loc)
									if ("killbot")
										new/mob/monster/W1A4_Farm/Farmer_Killbot(loc)
							if(W1A4_count < 15)
								sleep(100)
							else
								sleep(900)
			}

			Chicken_Mc_Evil  //Level 8 = +160 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_chicken_mc_evil.dmi'
				//Set the MOB's level
				level_total = 8
				//Set the MOB's exp value
				exp_unspent = 80

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 0  // melee damage (strenth + strength)
				mab = 20  // melee attack bonus (strenth + speed)
				mad = 30  // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 40  // ranged evasion bonus (speed + constitution)

				mgd  = 0 // magic damage (intelligence + strength)
				mgab = 0 // magic accuracy bonus (intelligence + luck)
				mgad = 40 // magic attack dodge (luck + constitution)

				pdr  = 0 // melee damage resistance (strength + constitution)
				mgdr = 0 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 10 // action points (speed + speed)
				hp   = 0 // hit points (constitution + constitution)
				mp   = 0 // mana points (intelligence + intelligence)

				ap_regen = 5  //20 skill cost

				R_hand = "Kitchen Knife"
				attack1 = /obj/proc/Stab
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

			Deviled_Ham  //level 10 = +200 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_deviled_ham.dmi'
				//Set the MOB's level
				level_total = 10
				//Set the MOB's exp value
				exp_unspent = 100

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 30  // melee damage (strenth + strength)
				mab = 30  // melee attack bonus (strenth + speed)
				mad = 10  // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 10  // ranged evasion bonus (speed + constitution)

				mgd  = 0 // magic damage (intelligence + strength)
				mgab = 0 // magic accuracy bonus (intelligence + luck)
				mgad = 10 // magic attack dodge (luck + constitution)

				pdr  = 40 // melee damage resistance (strength + constitution)
				mgdr = 10  // magic damage resistance (intelligence + constitution)
				km   = 0  // karma modifier (luck + luck)

				ap   = 0  // action points (speed + speed)
				hp   = 30 // hit points (constitution + constitution)
				mp   = 0  // mana points (intelligence + intelligence)

				hp_regen = 5  //30 skill cost

				attack1 = /mob/monster/proc/Gore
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

			Farm_Hand //level 11 = +220 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_robotdrone.dmi'
				//Set the MOB's level
				level_total = 7
				//Set the MOB's exp value
				exp_unspent = 70

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 0   // melee damage (strenth + strength)
				mab = 0   // melee attack bonus (strenth + speed)
				mad = 10  // melee attack dodge (strength + luck)

				rd  = 35  // ranged damage (speed + luck)
				rab = 35  // ranged attack bonus (speed + intelligence)
				rad = 35  // ranged evasion bonus (speed + constitution)

				mgd  = 0  // magic damage (intelligence + strength)
				mgab = 0  // magic accuracy bonus (intelligence + luck)
				mgad = 35 // magic attack dodge (luck + constitution)

				pdr  = 30 // melee damage resistance (strength + constitution)
				mgdr = 30 // magic damage resistance (intelligence + constitution)
				km   = 0  // karma modifier (luck + luck)

				ap   = 0  // action points (speed + speed)
				hp   = 20 // hit points (constitution + constitution)
				mp   = 0  // mana points (intelligence + intelligence)

				min_dist = 3
				R_hand = "Shot Gun"
				attack1 = /obj/proc/Double_Tap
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
					spawn(5) AI_slinger()
			}

			Farmer_Killbot //level 15 = +300 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_axebot2.dmi'
				//Set the MOB's level
				level_total = 15
				//Set the MOB's exp value
				exp_unspent = 150

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 50  // melee damage (strenth + strength)
				mab = 50  // melee attack bonus (strenth + speed)
				mad = 0   // melee attack dodge (strength + luck)

				rd  = 0   // ranged damage (speed + luck)
				rab = 0   // ranged attack bonus (speed + intelligence)
				rad = 50  // ranged evasion bonus (speed + constitution)

				mgd  = 0  // magic damage (intelligence + strength)
				mgab = 0  // magic accuracy bonus (intelligence + luck)
				mgad = 50 // magic attack dodge (luck + constitution)

				pdr  = 30 // melee damage resistance (strength + constitution)
				mgdr = 20 // magic damage resistance (intelligence + constitution)
				km   = 0  // karma modifier (luck + luck)

				ap   = 20 // action points (speed + speed)
				hp   = 30 // hit points (constitution + constitution)
				mp   = 0 // mana points (intelligence + intelligence)

				R_hand = "Bloody Axe"
				attack1 = /obj/proc/Cleave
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
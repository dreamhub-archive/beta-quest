mob
{
	monster
	{
		W1A5_Factory
		{
			luminosity = 1

			proc
				Death()
					W1A5_count--
					..()

			Flame_Up
				var/frequency = 50

				New()
					spawn(5)
						AI()
					..()

				proc
					AI()
						while(1)
							sleep(frequency)
							new/mob/animation/Fire_Ball_Up(loc)

			W1A5_Spawner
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
							if(W1A5_count > 20)
								sleep(900)
							else
								W1A5_count++
								var/type = pick(prob(20);"rWizard", prob(20);"fWraith",prob(30); "pDrone",prob(20); "ghostW", prob(10); "ghostF")
								switch(type)
									if ("rWizard")
										new/mob/monster/W1A5_Factory/Red_Wizard(loc)
									if ("fWraith")
										new/mob/monster/W1A5_Factory/Fire_Wraith(loc)
									if ("pDrone")
										new/mob/monster/W1A5_Factory/Proto_Drone(loc)
									if ("ghostW")
										new/mob/monster/W1A5_Factory/Ghost_Worker(loc)
									if ("ghostF")
										new/mob/monster/W1A5_Factory/Ghost_Forman(loc)
							if(W1A5_count < 15)
								sleep(100)
							else
								sleep(900)
			}

			Red_Wizard //Level 12 = +240 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_wizard_red.dmi'
				//Set the MOB's level
				level_total = 12
				//Set the MOB's exp value
				exp_unspent = 120

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 0  // melee damage (strenth + strength)
				mab = 0  // melee attack bonus (strenth + speed)
				mad = 10  // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 25  // ranged evasion bonus (speed + constitution)

				mgd  = 30 // magic damage (intelligence + strength)
				mgab = 30 // magic accuracy bonus (intelligence + luck)
				mgad = 30 // magic attack dodge (luck + constitution)

				pdr  = 0 // melee damage resistance (strength + constitution)
				mgdr = 20 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 10 // action points (speed + speed)
				hp   = 10 // hit points (constitution + constitution)
				mp   = 10 // mana points (intelligence + intelligence)

				fire_skl = 40

				mp_regen = 5 //25 skill cost

				min_dist = 4
				attack1 = null
				attack2 = null
				spell_1 = /obj/proc/Fire_Bolt
				spell_2 = null

				//Custom New() proc
				New()
					//Give it full stats at creation
					current_ap = (ap + speed + speed)
					current_hp = (hp + constitution + constitution)
					current_mp = (mp + intelligence + intelligence)

					//Run the previous new
					..()

					//Wait half a second and then start its AI
					spawn(5) AI_nuker()

			}

			Fire_Wraith //Level 12 = +240 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_wraith_fire.dmi'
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

				ap   = 0 // action points (speed + speed)
				hp   = 10 // hit points (constitution + constitution)
				mp   = 10 // mana points (intelligence + intelligence)

				fire_skl = 20
				watr_skl = 20

				R_hand = "Burning Fist"

				attack1 = /obj/proc/Swing
				attack2 = null
				spell_1 = /obj/proc/Shock_of_Steam
				spell_2 = null

				//Custom New() proc
				New()
					//Give it full stats at creation
					current_ap = (ap + speed + speed)
					current_hp = (hp + constitution + constitution)
					current_mp = (mp + intelligence + intelligence)

					//Run the previous new
					..()

					//Wait half a second and then start its AI
					spawn(5) AI_melee_magic()

			}


			Proto_Drone //Level 13 = +260 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_T1000.dmi'
				//Set the MOB's level
				level_total = 13
				//Set the MOB's exp value
				exp_unspent = 130

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 40  // melee damage (strenth + strength)
				mab = 40  // melee attack bonus (strenth + speed)
				mad = 40  // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 40  // ranged evasion bonus (speed + constitution)

				mgd  = 0 // magic damage (intelligence + strength)
				mgab = 0 // magic accuracy bonus (intelligence + luck)
				mgad = 40 // magic attack dodge (luck + constitution)

				pdr  = 40 // melee damage resistance (strength + constitution)
				mgdr = 20 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 0 // action points (speed + speed)
				hp   = 0 // hit points (constitution + constitution)
				mp   = 0 // mana points (intelligence + intelligence)

				R_hand = "Inanimate Carbon Rod"

				attack1 = /obj/proc/Skewer
				attack2 = null
				spell_1 = null
				spell_2 = null

				//Custom New() proc
				New()
					//Give it full stats at creation
					current_ap = (ap + speed + speed)
					current_hp = (hp + constitution + constitution)
					current_mp = (mp + intelligence + intelligence)

					//Run the previous new
					..()

					//Wait half a second and then start its AI
					spawn(5) AI_charger()

			}


			Ghost_Worker //Level 16 = +320 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_ghost_worker.dmi'
				//Set the MOB's level
				level_total = 16
				//Set the MOB's exp value
				exp_unspent = 160

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 50  // melee damage (strenth + strength)
				mab = 50  // melee attack bonus (strenth + speed)
				mad = 50  // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 40  // ranged evasion bonus (speed + constitution)

				mgd  = 0 // magic damage (intelligence + strength)
				mgab = 0 // magic accuracy bonus (intelligence + luck)
				mgad = 40 // magic attack dodge (luck + constitution)

				pdr  = 30 // melee damage resistance (strength + constitution)
				mgdr = 30 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 10 // action points (speed + speed)
				hp   = 20 // hit points (constitution + constitution)
				mp   = 0 // mana points (intelligence + intelligence)

				attack1 = /obj/proc/Kick
				attack2 = null
				spell_1 = null
				spell_2 = null

				//Custom New() proc
				New()
					//Give it full stats at creation
					current_ap = (ap + speed + speed)
					current_hp = (hp + constitution + constitution)
					current_mp = (mp + intelligence + intelligence)

					//Run the previous new
					..()

					//Wait half a second and then start its AI
					spawn(5) AI_charger()

			}


			Ghost_Forman //Level 18 = +360 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_ghost_forman.dmi'
				//Set the MOB's level
				level_total = 18
				//Set the MOB's exp value
				exp_unspent = 180

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 50  // melee damage (strenth + strength)
				mab = 50  // melee attack bonus (strenth + speed)
				mad = 50  // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 40  // ranged evasion bonus (speed + constitution)

				mgd  = 0 // magic damage (intelligence + strength)
				mgab = 0 // magic accuracy bonus (intelligence + luck)
				mgad = 40 // magic attack dodge (luck + constitution)

				pdr  = 40 // melee damage resistance (strength + constitution)
				mgdr = 40 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 10 // action points (speed + speed)
				hp   = 40 // hit points (constitution + constitution)
				mp   = 0 // mana points (intelligence + intelligence)

				R_hand = "Clip Board"

				attack1 = /obj/proc/Bash
				attack2 = null
				spell_1 = null
				spell_2 = null

				//Custom New() proc
				New()
					//Give it full stats at creation
					current_ap = (ap + speed + speed)
					current_hp = (hp + constitution + constitution)
					current_mp = (mp + intelligence + intelligence)

					//Run the previous new
					..()

					//Wait half a second and then start its AI
					spawn(5) AI_charger()

			}

		}
	}
}
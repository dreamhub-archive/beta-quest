obj
	loot
		Slime_Shard
			icon = 'ob_poops.dmi'

mob
{
	monster
	{
		W1A2_Sewer
		{
			luminosity = 1

			proc
				Death()
					W1A2_count--
					..()

			W1A2_Spawner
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
							if(W1A2_count > 20)
								sleep(900)
							else
								W1A2_count++
								var/type = pick(prob(50);"baby",prob(20); "green",prob(20); "blue", prob(10); "red")
								switch(type)
									if ("baby")
										new/mob/monster/W1A2_Sewer/Baby_Slime(loc)
									if ("green")
										new/mob/monster/W1A2_Sewer/Green_Slime(loc)
									if ("blue")
										new/mob/monster/W1A2_Sewer/Blue_Slime(loc)
									if ("red")
										new/mob/monster/W1A2_Sewer/Red_Slime(loc)
							if(W1A2_count < 15)
								sleep(100)
							else
								sleep(900)
			}

			Baby_Slime //Level 0 = +0 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_slime_baby.dmi'
				//Set the MOB's level
				level_total = 0
				//Set the MOB's exp value
				exp_unspent = 5

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 0  // melee damage (strenth + strength)
				mab = 0  // melee attack bonus (strenth + speed)
				mad = 0  // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 0  // ranged evasion bonus (speed + constitution)

				mgd  = 0 // magic damage (intelligence + strength)
				mgab = 0 // magic accuracy bonus (intelligence + luck)
				mgad = 0 // magic attack dodge (luck + constitution)

				pdr  = 0 // melee damage resistance (strength + constitution)
				mgdr = 0 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 0 // action points (speed + speed)
				hp   = 0 // hit points (constitution + constitution)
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

					//Run the previous new
					..()

					//Wait half a second and then start its AI
					spawn(5) AI_charger()

				/*
				Death()
					new/obj/loot/Slime_Shard(loc)
					..()
				*/
			}

			Green_Slime //Level 1 = +20 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_slime_green.dmi'
				//Set the MOB's level
				level_total = 1
				//Set the MOB's exp value
				exp_unspent = 10

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 0  // melee damage (strenth + strength)
				mab = 0  // melee attack bonus (strenth + speed)
				mad = 5   // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 5  // ranged evasion bonus (speed + constitution)

				mgd  = 0 // magic damage (intelligence + strength)
				mgab = 0 // magic accuracy bonus (intelligence + luck)
				mgad = 5 // magic attack dodge (luck + constitution)

				pdr  = 0 // melee damage resistance (strength + constitution)
				mgdr = 0 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 0 // action points (speed + speed)
				hp   = 5 // hit points (constitution + constitution)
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

			Blue_Slime //Level 2 = +40 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_slime_blue.dmi'
				//Set the MOB's level
				level_total = 2
				//Set the MOB's exp value
				exp_unspent = 20

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 5  // melee damage (strenth + strength)
				mab = 5  // melee attack bonus (strenth + speed)
				mad = 5  // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 5  // ranged evasion bonus (speed + constitution)

				mgd  = 0 // magic damage (intelligence + strength)
				mgab = 0 // magic accuracy bonus (intelligence + luck)
				mgad = 5 // magic attack dodge (luck + constitution)

				pdr  = 5 // melee damage resistance (strength + constitution)
				mgdr = 5 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 0 // action points (speed + speed)
				hp   = 5 // hit points (constitution + constitution)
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

			Red_Slime //Level 3 = +60 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_slime_red.dmi'
				//Set the MOB's level
				level_total = 3
				//Set the MOB's exp value
				exp_unspent = 30

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 10  // melee damage (strenth + strength)
				mab = 10  // melee attack bonus (strenth + speed)
				mad = 0  // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 10  // ranged evasion bonus (speed + constitution)

				mgd  = 0 // magic damage (intelligence + strength)
				mgab = 0 // magic accuracy bonus (intelligence + luck)
				mgad = 10 // magic attack dodge (luck + constitution)

				pdr  = 0 // melee damage resistance (strength + constitution)
				mgdr = 0 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 10 // action points (speed + speed)
				hp   = 10 // hit points (constitution + constitution)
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
		}
	}
}

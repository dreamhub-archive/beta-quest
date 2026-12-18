mob
{
	npc
	{
		Trainer
		{
			Zombie_Trainer
			{
				safe = 1

				//Adjust these values to control max training from this mob
				//ATTRIBUTES
				strength = 30
				speed = 30
				constitution = 30
				intelligence = 30
				luck = 30

				//SECONDARY SKILLS
				md  = 60 // melee damage (strenth + strength)
				mab = 60 // melee attack bonus (strenth + speed)
				mad = 60 // melee attack dodge (strength + luck)

				rd  = 60 // ranged damage (speed + luck)
				rab = 60 // ranged attack bonus (speed + intelligence)
				rad = 60 // ranged evasion bonus (speed + constitution)

				mgd  = 60 // magic damage (intelligence + strength)
				mgab = 60 // magic accuracy bonus (intelligence + luck)
				mgad = 60 // magic attack dodge (luck + constitution)

				pdr  = 60 // melee damage resistance (strength + constitution)
				mgdr = 60 // magic damage resistance (intelligence + constitution)
				km   = 60 // karma modifier (luck + luck)

				ap = 50 //action points (speed + speed)
				hp = 50 // hit points (constitution + constitution)
				mp = 50 // mana points (intelligence + intelligence)

				//COMBAT SKILLS
				hth_skl = 40 //hand to hand skill
				sla_skl = 40 //slashing skill
				prc_skl = 40 //piercing skill
				bsh_skl = 40 //bashing skill
				thw_skl = 40 //throwing skill
				smg_skl = 40 //small gun skill
				bgg_skl = 40 //big gun skill

				//MAGIC SKILLS
				fire_skl = 40 //fire magic skill
				erth_skl = 40 //earth magic skill
				watr_skl = 40 //water magic skill
				wind_skl = 40 //wind magic skill
				dark_skl = 40 //dark magic skill
				whte_skl = 40 //light magic skill

				New()
					..()
					current_hp = 20
					AI()

				proc
					AI()
					{
						verbs += /mob/npc/trainers/proc/Train_in_Strength
						//verbs += /mob/npc/trainers/proc/Train_in_Speed
						verbs += /mob/npc/trainers/proc/Train_in_Constitution
						verbs += /mob/npc/trainers/proc/Train_in_Intelligence
						//verbs += /mob/npc/trainers/proc/Train_in_Luck

						verbs += /mob/npc/trainers/proc/Increase_Hit_Points
						//verbs += /mob/npc/trainers/proc/Increase_Action_Points
						//verbs += /mob/npc/trainers/proc/Increase_Mana_Points

						verbs += /mob/npc/trainers/proc/Train_in_Melee_Damage
						verbs += /mob/npc/trainers/proc/Train_in_Melee_Attack_Bonus
						verbs += /mob/npc/trainers/proc/Train_in_Melee_Evasion

						//verbs += /mob/npc/trainers/proc/Train_in_Ranged_Damage
						//verbs += /mob/npc/trainers/proc/Train_in_Ranged_Attack_Bonus
						verbs += /mob/npc/trainers/proc/Train_in_Ranged_Evasion

						//verbs += /mob/npc/trainers/proc/Train_in_Magic_Damage
						//verbs += /mob/npc/trainers/proc/Train_in_Magic_Attack_Bonus
						verbs += /mob/npc/trainers/proc/Train_in_Magic_Evasion

						verbs += /mob/npc/trainers/proc/Train_in_Physical_Damage_Resistance
						verbs += /mob/npc/trainers/proc/Train_in_Magic_Damage_Resistance
						//verbs += /mob/npc/trainers/proc/Train_in_Karma

						verbs += /mob/npc/trainers/proc/Train_in_Bashing_Skill
						//verbs += /mob/npc/trainers/proc/Train_in_Big_Guns_Skill
						verbs += /mob/npc/trainers/proc/Train_in_Hand_to_Hand_Skill
						verbs += /mob/npc/trainers/proc/Train_in_Piercing_Skill
						//verbs += /mob/npc/trainers/proc/Train_in_Small_Guns_Skill
						verbs += /mob/npc/trainers/proc/Train_in_Slashing_Skill
						//verbs += /mob/npc/trainers/proc/Train_in_Throwing_Skill

						//verbs += /mob/npc/trainers/proc/Train_in_Fire_Magic_Skill
						verbs += /mob/npc/trainers/proc/Train_in_Wind_Magic_Skill
						verbs += /mob/npc/trainers/proc/Train_in_Water_Magic_Skill
						//verbs += /mob/npc/trainers/proc/Train_in_Earth_Magic_Skill
						//verbs += /mob/npc/trainers/proc/Train_in_Light_Magic_Skill
						verbs += /mob/npc/trainers/proc/Train_in_Dark_Magic_Skill
					}

				icon = 'mon_zombiemuppet.dmi'
				desc = "An odd creature that lives in the sewers."
			}
		}
	}

	monster
	{
		W1A6_Deep_Sewer
		{
			proc
				Death()
					W1A6_count--
					..()

			W1A6_Deep_Sewer_Slime_Spawner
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
							if(W1A6_count > 20)
								sleep(900)
							else
								W1A6_count++
								var/type = pick(prob(50);"purple",prob(50);"black")
								switch(type)
									if ("purple")
										new/mob/monster/W1A6_Deep_Sewer/Purple_Slime(loc)
									if ("black")
										new/mob/monster/W1A6_Deep_Sewer/Black_Slime(loc)
							if(W1A6_count < 15)
								sleep(100)
							else
								sleep(900)
			}

			W1A6_Deep_Sewer_Tenticle_Spawner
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
							if(W1A6_count > 20)
								sleep(900)
							else
								W1A6_count++
								var/type = pick(prob(45);"purple",prob(45);"red",prob(10);"black")
								switch(type)
									if ("purple")
										new/mob/monster/W1A6_Deep_Sewer/Purple_Tenticle(loc)
									if ("red")
										new/mob/monster/W1A6_Deep_Sewer/Red_Tenticle(loc)
									if ("black")
										new/mob/monster/W1A6_Deep_Sewer/Black_Tenticle(loc)
							if(W1A6_count < 25)
								sleep(100)
							else
								sleep(900)

			}

			Purple_Slime //Level 15 = +300 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_slime_purple.dmi'
				//Set the MOB's level
				level_total = 15
				//Set the MOB's exp value
				exp_unspent = 150

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 25  // melee damage (strenth + strength)
				mab = 25  // melee attack bonus (strenth + speed)
				mad = 50   // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 50  // ranged evasion bonus (speed + constitution)

				mgd  = 0 // magic damage (intelligence + strength)
				mgab = 0 // magic accuracy bonus (intelligence + luck)
				mgad = 50 // magic attack dodge (luck + constitution)

				pdr  = 50 // melee damage resistance (strength + constitution)
				mgdr = 50 // magic damage resistance (intelligence + constitution)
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

					//Wait half a second and run the previous new
					..()

					//Wait half a second and then start its AI
					spawn(5) AI_charger()
			}

			Black_Slime //Level 16 = +320 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_slime_black.dmi'
				//Set the MOB's level
				level_total = 16
				//Set the MOB's exp value
				exp_unspent = 160

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 50  // melee damage (strenth + strength)
				mab = 50  // melee attack bonus (strenth + speed)
				mad = 50   // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 50  // ranged evasion bonus (speed + constitution)

				mgd  = 0 // magic damage (intelligence + strength)
				mgab = 0 // magic accuracy bonus (intelligence + luck)
				mgad = 50 // magic attack dodge (luck + constitution)

				pdr  = 10 // melee damage resistance (strength + constitution)
				mgdr = 10 // magic damage resistance (intelligence + constitution)
				km   = 50 // karma modifier (luck + luck)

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

					//Wait half a second and run the previous new
					..()

					//Wait half a second and then start its AI
					spawn(5) AI_charger()
			}

			Purple_Tenticle //Level 18 = +360 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_tentacle_purple.dmi'
				//Set the MOB's level
				level_total = 18
				//Set the MOB's exp value
				exp_unspent = 180

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 30  // melee damage (strenth + strength)
				mab = 30  // melee attack bonus (strenth + speed)
				mad = 20   // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 20  // ranged evasion bonus (speed + constitution)

				mgd  = 30 // magic damage (intelligence + strength)
				mgab = 30 // magic accuracy bonus (intelligence + luck)
				mgad = 30 // magic attack dodge (luck + constitution)

				pdr  = 20 // melee damage resistance (strength + constitution)
				mgdr = 20 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 20 // action points (speed + speed)
				hp   = 20 // hit points (constitution + constitution)
				mp   = 20 // mana points (intelligence + intelligence)

				dark_skl = 30
				whte_skl = 30
				watr_skl = 0
				fire_skl = 0
				erth_skl = 0
				wind_skl = 0

				attack1 = /mob/monster/proc/Slam
				attack2 = null
				spell_1 = /obj/proc/Poison_Blood  //dark & watr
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

			Red_Tenticle //Level 18 = +360 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_tentacle_red.dmi'
				//Set the MOB's level
				level_total = 18
				//Set the MOB's exp value
				exp_unspent = 180

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 30  // melee damage (strenth + strength)
				mab = 30  // melee attack bonus (strenth + speed)
				mad = 30   // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 40  // ranged evasion bonus (speed + constitution)

				mgd  = 30 // magic damage (intelligence + strength)
				mgab = 30 // magic accuracy bonus (intelligence + luck)
				mgad = 40 // magic attack dodge (luck + constitution)

				pdr  = 30 // melee damage resistance (strength + constitution)
				mgdr = 20 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 10 // action points (speed + speed)
				hp   = 20 // hit points (constitution + constitution)
				mp   = 10 // mana points (intelligence + intelligence)

				dark_skl = 40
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

			Black_Tenticle //Level 20 = +400 skill
			{
				//Need to give the MOB an Icon
				icon = 'mon_tentacle_black.dmi'
				//Set the MOB's level
				level_total = 20
				//Set the MOB's exp value
				exp_unspent = 200

				//All mobs have 10s for attributes
				//they vary on the skill levels
				md  = 30  // melee damage (strenth + strength)
				mab = 30  // melee attack bonus (strenth + speed)
				mad = 30   // melee attack dodge (strength + luck)

				rd  = 0  // ranged damage (speed + luck)
				rab = 0  // ranged attack bonus (speed + intelligence)
				rad = 30  // ranged evasion bonus (speed + constitution)

				mgd  = 30 // magic damage (intelligence + strength)
				mgab = 30 // magic accuracy bonus (intelligence + luck)
				mgad = 30 // magic attack dodge (luck + constitution)

				pdr  = 30 // melee damage resistance (strength + constitution)
				mgdr = 30 // magic damage resistance (intelligence + constitution)
				km   = 0 // karma modifier (luck + luck)

				ap   = 20 // action points (speed + speed)
				hp   = 30 // hit points (constitution + constitution)
				mp   = 20 // mana points (intelligence + intelligence)

				dark_skl = 30
				whte_skl = 0
				watr_skl = 0
				fire_skl = 30
				erth_skl = 0
				wind_skl = 0

				attack1 = /mob/monster/proc/Slam
				attack2 = null
				spell_1 = /obj/proc/Brain_Boil  //fire & dark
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
		}
	}
}
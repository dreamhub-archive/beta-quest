mob
{
	monster
	{
		var/dead = 0
		var/attack1 = null
		var/attack2 = null
		var/spell_1 = null
		var/spell_2 = null
		var/min_dist = 0
		var/prcnt = 50

		//Like PC move but, without
		//   the message on failure
		Move()
		{
			if (src.current_ap >= move_rate)
				src.current_ap -= move_rate
				return ..()
		}

		proc
		{
			//Basic move randomly Command
			idle()
			{
				step_rand(src)
			}

			//Basic move to command
			track(M)
			{
				return step_towards(src,M)
			}

			//Basic move away from command
			flee(M)
			{
				return step_away(src, M, 9)
			}

			//Charger AI
			//	This AI will run strait at the PC and use its
			//	basic melee attack, repeativly
			AI_charger()
			{
				while(!src.dead) //Infinite loop until monster is killed
				{
					while(current_ap > 0) //Can I do something?
					{
						for(var/mob/pc/M in view(src)) //Do I see someone?
						{
							//While I'm not dead and there is a PC inview
							while(!dead && M.client && M in view(src))
							{
								src.enemy = M

								//Am I next to the PC
								if(get_dist(src,M) <= 1)
								{
									call(src.attack1)()
								}
								//I'm more than 1 tile away
								else
									//world << track(M)
									if(!track(M)) //Take one step twoards the PC
										step_rand(src)
								sleep(10) //Wait a second
							}
						}
						while(current_ap > 4 && current_hp < (hp + 20))
							Rest_()
						if (current_ap > 0) //Its has no PCs to play with
							idle() //Move 1 step randomly
						sleep(30)
					}
					sleep (30) //Wait 3 seconds
				}
				return 1 //This will never happen
			}

			//Melee&Magic AI
			//	This AI will run strait at the PC and use its
			//	basic melee attack, repeativly casting its
			//  spell whenever it can.
			AI_melee_magic()
			{
				while(!src.dead) //Infinite loopy
				{
					while(current_ap > 0) //Can I do something?
					{
						for(var/mob/pc/M in view(src)) //Do I see someone?
						{
							while(!dead && M.client && M in view(src)) //While there is a PC inview
							{
								src.enemy = M

								if(get_dist(src,M) <= 1) //Am I next to the PC
								{
									//world << "I am next to [M]"
									if(call(src.spell_1)())
										//spell was cast
									else
										//spell failed, melee
										call(src.attack1)()
									sleep(10)
								}
								//I'm more than 1 tile away
								else
									if(!track(M)) //Take one step twoards the PC
										//world << "Can't Get Closer"
										step_rand(src)
								sleep(10) //Wait half a second
							}
						}
						while(current_ap > 4 && current_hp < (hp + 20))
							Rest_()
						while(current_ap > 4 && current_mp < (mp + 20))
							Meditate_()
						if (current_ap > 0) //Its has no PCs to play with
							idle() //Move 1 step randomly
						sleep(30)
					}
					sleep (30) //Wait 3 seconds
				}
				return 1 //This will never happen
			}

			//Slinger AI
			//	This AI will try to maintain a set distance
			//	from its target, and attack from ranged.
			AI_slinger()
			{
				while(!src.dead) //Infinite loopy
				{
					while(current_ap > 0) //Can I do something?
					{
						for(var/mob/pc/M in view(src)) //Do I see someone?
						{
							while(!dead && M.client && M in view(src)) //While there is a PC in view
							{
								src.enemy = M

								if(get_dist(src,M) >= src.min_dist) //Am I at my prefered distance?
								{
									call(src.attack1)()
								}
								//I'm too close move away
								else
									if (!flee(M)) //Try to Take one step twoards the PC, if it can't flee it should attack.
										call(src.attack1)()
								sleep(10) //Wait half a second
							}
						}
						while(current_ap > 4 && current_hp < (hp + 20))
							Rest_()
						if (current_ap > 0) //Its has no PCs to play with
							idle() //Move 1 step randomly
						sleep(30)
					}
					sleep (30) //Wait 3 seconds
				}
				return 1 //This will never happen
			}

			//Healer AI
			//	This AI will try to heal any monsters that
			//	are at less than prcnt% health.  Otherwise it
			//  will attack players as normal.
			AI_healer()
			{
				while(!src.dead) //Infinite loopy
				{
					while(current_ap > 0) //Can I do something?
					{
						//Check for healing first.
						//Do I see any monsters?
						for(var/mob/monster/M in view(src))
						{
							src.enemy = M

							//Are any of them less than prcnt% health?
							if(M.current_hp < ((M.hp + M.constitution + M.constitution) * src.prcnt))
							{
								//Try to cast my heal
								call(src.spell_1)()
								sleep(10)
							}
						}

						//Do I see any players?
						for(var/mob/pc/M in view(src))
						{
							while(!dead && M.client && M in view(src)) //While there is a PC in view
							{
								src.enemy = M

								if(get_dist(src,M) <= 1 && M.client) //Am I next to the PC
									//Try to attack
									call(src.attack1)()
								//I'm more than 1 tile away
								else
									if(!track(M)) //Take one step twoards the PC
										//world << "Can't Get Closer"
										step_rand(src)
								sleep(10) //Wait half a second
							}

						}

						while(current_ap > 4 && current_mp < (mp + 20))
							Meditate_()
						while(current_ap > 4 && current_hp < (hp + 20))
							Rest_()
						if (current_ap > 0) //Its has no PCs attack or Monsters to heal
							idle() //Move 1 step randomly
						sleep(30)
					}
					sleep (30) //Wait 3 seconds
				}
				return 1 //This will never happen
			}


			//Nuker AI
			//	This AI will try to use magic on its
			//  target.  Otherwise it will run away
			//  if it is out of mana.
			AI_nuker()
			{
				while(!src.dead) //Infinite loopy
				{
					while(current_ap > 0) //Can I do something?
					{
						//Do I see any players?
						for(var/mob/pc/M in view(src))
						{
							//While there is a PC in view
							while(!dead && M.client && M in view(src))
							{
								src.enemy = M

								if(get_dist(src,M) >= src.min_dist) //Am I at my prefered distance?
								{
									call(src.spell_1)()
								}
								//I'm too close move away
								else
									if (!flee(M)) //Try to Take one step twoards the PC, if it can't flee it should attack.
										call(src.spell_1)()
								sleep(10) //Wait half a second
							}
						}

						while(current_ap > 4 && current_mp < (mp + 20))
							Meditate_()
						while(current_ap > 4 && current_hp < (hp + 20))
							Rest_()
						if (current_ap > 0) //Its has no PCs attack
							idle() //Move 1 step randomly
						sleep(30)
					}
					sleep (30) //Wait 3 seconds
				}
				return 1 //This will never happen
			}

			//Debuffer AI
			//	This AI will try to debuff any players it
			//	can see.  Otherwise it will attack players
			//  as normal.
			AI_debuffer()
			{
				while(!src.dead) //Infinite loopy
				{
					while(current_ap > 0) //Can I do something?
					{
						//Check for healing first.
						//Do I see any monsters?
						for(var/mob/monster/M in view(src))
						{
							//Are any of them less than prcnt% health?
							if(1)
							{
								sleep(10)
							}
						}

						//Do I see any players?
						for(var/mob/pc/M in view(src))
						{
							//While there is a PC in view, and I have action points to attack.
							while(1)
							{
								if(get_dist(src,M) <= 1) //Am I next to the PC
								{
									if (1)
										sleep(10)
									else
										sleep(10)

								}
								//I'm more than 1 tile away
								else
									track(M) //Take one step twoards the PC
								sleep(10) //Wait half a second
							}
						}

						while(current_ap > 4 && current_mp < (mp + 20))
							Meditate_()
						while(current_ap > 4 && current_hp < (hp + 20))
							Rest_()
						if (current_ap > 0) //Its has no PCs attack or Monsters to heal
							idle() //Move 1 step randomly
						sleep(30)
					}
					sleep (30) //Wait 3 seconds
				}
				return 1 //This will never happen
			}
		}
	}
}
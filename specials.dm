mob
{
	pc
	{
		var/list/specials = new/list("None")
	}

	npc
	{
		trainers
		{
			proc
			{
/****************************************************************************************/
/****************************** SPECIALS TRAINING ***************************************/
/****************************************************************************************/
				Increase_Mana_Regen()
				{
					//This will increase the rate at which mana regens
					usr:specials -= "Mana Recovery Increase. ([usr.mp_regen])"
					usr.mp_regen += 1
					usr:specials += "Mana Recovery Increase. ([usr.mp_regen])"
				}

				Increase_Movement_Rate()
				{
					//safe users have -1 movement speed
					if(usr.safe)
						//This will decrease the cost for moving 1 tile
						usr:specials -= "Movement Rate Increase. ([(-1 * usr.move_rate) * 10])"
						usr.move_rate -= 0.1
						usr:specials += "Movement Rate Increase. ([(-1 * usr.move_rate) * 10])"
					else
						//This will decrease the cost for moving 1 tile
						usr:specials -= "Movement Rate Increase. ([(1 - usr.move_rate) * 10])"
						usr.move_rate -= 0.1
						usr:specials += "Movement Rate Increase. ([(1 - usr.move_rate) * 10])"
				}

				Increase_Action_Point_Regen()
				{
					//This will increase the rate at which action points regen
					usr:specials -= "Action Point Recovery Increase. ([usr.ap_regen])"
					usr.ap_regen += 1
					usr:specials += "Action Point Recovery Increase. ([usr.ap_regen])"
				}

				Increase_Health_Regen()
				{
					//This will increase the rate at which health regens
					usr:specials -= "Health Regeneration Increase. ([usr.hp_regen])"
					usr.hp_regen += 1
					usr:specials += "Health Regeneration Increase. ([usr.hp_regen])"
				}
			}
		}
	}
}
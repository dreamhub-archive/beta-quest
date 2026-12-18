mob
	var
		tmp
			mob/enemy
			enemy_marker
			enemy_health
			enemy_health_b
			barToggle = 1
			target_icon = 'selected.dmi'

client
	Click(mob/M)
		if(istype(M,/mob/))
			call(usr,/mob/proc/Target)(M)
		..()

mob
{
	proc
		Target(M)
			//world << "[M]"

			del src.enemy_marker
			del src.enemy_health
			del src.enemy_health_b

			src.barToggle = 1

			src.target_icon = 'selected.dmi'
			if(M:safe)
				src << "Target is in a safe area, and cannot be targeted by players."
				return 1
			else if(M:client)
				if(src.safe)
					src << "You cannot target players while in a safe area."
					return 1
				src.target_icon += rgb(0,0,180)
			else
				src.target_icon += rgb(0,180,0)
			src.enemy = M
			src.enemy_marker = image(src.target_icon,M)
			M:HAPmeters.HPM.num = (M:current_hp / (M:hp + M:constitution * 2)) * M:HAPmeters.HPM.width
			M:HAPmeters.Update()
			M:HAPmeters.HPM.pixel_y = 10
			M:HAPmeters.HPM.layer = MOB_LAYER + 1
			src.enemy_health = image(M:HAPmeters.HPM,M)

			src << src.enemy_marker
			src << src.enemy_health

			src << "You target [src.enemy]"
	pc
	{
		verb
		{
			//Targets target's target
			Assist_Target()
			{
				if(usr.enemy == null)
					usr << "You have no target."
				else if(usr.enemy == usr)
					usr << "You cannot assist yourself."
				else
					if(usr.enemy.enemy == null)
						usr << "Your target has no target."
					else
						Target(usr.enemy.enemy)
				return 1
			}

			//Target self
			Target_Self()
			{
				Target(usr)
			}

			//target the nearest monster
			Target_Nearest_Player()
			{
				for(var/mob/pc/M in oview(src))
					if(istype(M))
						Target(M)
					return 1
				usr << "No other players in sight.  Target unchanged."
			}

			//target the nearest monster
			Target_Nearest_Monster()
			{
				for(var/mob/monster/M in oview(src))
					if(istype(M))
						Target(M)
					return 1
				usr << "No monsters in sight.  Target unchanged."
			}

			//Set the users current target to null
			Clear_Target()
			{
				del usr.enemy_marker
				del usr.enemy_health
				usr.enemy = null
				usr << "You no longer have a target."
			}

			//Examines the current target
			Examine_Target()
			{
				if(usr.enemy == null)
					usr << "You have no target"
				else
					var
						diff = usr.enemy.level_total - usr.level_total
					if(diff > 5)
						usr << "<font color=red>The [usr.enemy] looks alot tougher than you.</font>"
					else if(diff > 1)
						usr << "<font color=yellow>The [usr.enemy] looks tougher than you.</font>"
					else if(diff > -2)
						usr << "The [usr.enemy] is as strong as you are."
					else if (diff > -5)
						usr << "<font color=blue>The [usr.enemy] is weaker than you are.</font>"
					else
						usr << "<font color=green>The [usr.enemy] is much weaker than you are.</font>"
			}
		}
	}
}

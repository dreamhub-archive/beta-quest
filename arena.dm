area
{
	Arena_Mall
	{
		var
			max_capacity = 2
			arena_name = "BetaVille Mall Arena"

		Enter(mob/M)
			var/current_capacity = 0
			var mob/X
			if(istype(M,/mob/pc) && M.client)
				for(X as mob in contents)
				{
					if(X.client)
					{
						current_capacity++
					}
				}

				if(current_capacity < max_capacity)
					contents << "[M] has entered the arena. [current_capacity + 1] of [max_capacity] are currently in this arena."
					M << "You have entered an arena. [current_capacity + 1] of [max_capacity] are currently in this arena."

					M << "You left the safe area."
					if(M:move_rate <= 0)
						M:move_rate += 1
					M:safe = 0

					return 1
				else
					M << "This arena is currently full.  [current_capacity] of [max_capacity] players."
					return 0
			else
				return 1

		Exited(mob/M)
			var/current_capacity = 0
			var mob/X
			if(istype(M,/mob/pc) && M.client)
				for(X as mob in contents)
				{
					if(X.client)
					{
						current_capacity++
					}
				}
				contents << "[M] has left the arena. [current_capacity  + 1] of [max_capacity] are currently in this arena."
				if(usr.current_hp < 0)
					world << "[M] has died in the [arena_name]!"

				M << "You have entered a safe area."
				M:safe = 1

				del M:enemy_marker
				del M:enemy_health
				M:enemy = null
				if(M:move_rate > 0)
					M:move_rate -= 1
				M << "You no longer have a target."
			return 1

		verb
			Arena_Status()
				var/current_capacity = 0
				var/mob/M
				for(M as mob in contents)
				{
					if(M.client)
					{
						current_capacity++
					}
				}

				usr << "This arena currently has [current_capacity] of [max_capacity] people."
	}

	Arena_Battle_Pit
	{
		var
			max_capacity = 5
			arena_name = "BetaVille Battle Pit"

		Enter(mob/M)
			var/current_capacity = 0
			var mob/X
			if(istype(M,/mob/pc) && M.client)
				for(X as mob in contents)
				{
					if(X.client)
					{
						current_capacity++
					}
				}

				if(current_capacity < max_capacity)
					contents << "[M] has entered the arena. [current_capacity + 1] of [max_capacity] are currently in this arena."
					M << "You have entered an arena. [current_capacity + 1] of [max_capacity] are currently in this arena."

					M << "You left the safe area."
					if(M:move_rate <= 0)
						M:move_rate += 1
					M:safe = 0

					return 1
				else
					M << "This arena is currently full.  [current_capacity] of [max_capacity] players."
					return 0
			else
				return 1

		Exited(mob/M)
			var/current_capacity = 0
			var mob/X
			if(istype(M,/mob/pc) && M.client)
				for(X as mob in contents)
				{
					if(X.client)
					{
						current_capacity++
					}
				}
				contents << "[M] has left the arena. [current_capacity  + 1] of [max_capacity] are currently in this arena."
				if(usr.current_hp < 0)
					world << "[M] has died in the [arena_name]!"

				M << "You have entered a safe area."
				M:safe = 1

				del M:enemy_marker
				del M:enemy_health
				M:enemy = null
				if(M:move_rate > 0)
					M:move_rate -= 1
				M << "You no longer have a target."
			return 1

		verb
			Arena_Status()
				var/current_capacity = 0
				var/mob/M
				for(M as mob in contents)
				{
					if(M.client)
					{
						current_capacity++
					}
				}

				usr << "This arena currently has [current_capacity] of [max_capacity] people."
	}
}
turf
	snow
		icon = 'tr_snow.dmi'


	zone_lines
		frost_field_to_city
		{
			icon = 'ob_exit_arrow.dmi'
			dir = 4

			verb
			{
				Go_to_the_City()
				{
					set src in oview(2)
					usr.loc = locate(1,(src.y + 25),1)

					usr << "You have entered a safe area."
					usr:safe = 1

					del usr:enemy_marker
					del usr:enemy_health
					usr:enemy = null
					if(usr:move_rate > 0)
						usr:move_rate -= 1
					usr << "You no longer have a target."
				}
			}
		}

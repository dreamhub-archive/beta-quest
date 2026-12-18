turf
{
	farm
	{
		fence
			icon = 'tr_farm_fence.dmi'

			density = 1
			opacity = 0

		barn
			icon = 'tr_barn.dmi'

			density = 1
			opacity = 1

		field
			icon = 'tr_farm_field.dmi'

		well
			icon = 'tr_farm_well.dmi'
	}

	zone_lines
		farm_to_city
		{
			icon = 'ob_exit_arrow.dmi'
			dir = 8

			verb
			{
				Go_to_the_City()
				{
					set src in oview(2)
					usr.loc = locate(100,(src.y + 25),1)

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
}
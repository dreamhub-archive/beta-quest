area
{
	sewer
		//luminosity = 0
}

turf
{
	objects
	{
		whirl_poor
			pool_a
				icon = 'tr_water_sewer.dmi'
				icon_state = "whirl pool"
				desc = "Desgusting."

				verb
					Jump_In()
						set src in oview(2)
						usr.loc = locate(15,35,6)

						usr << "You have entered the Deep Sewers."

			pool_b
				icon = 'tr_water_sewer.dmi'
				icon_state = "whirl pool"
				desc = "Desgusting."

				verb
					Jump_In()
						set src in oview(2)
						usr.loc = locate(35,5,6)

						usr << "You have entered the Deep Sewers."

		laders
			lader_a
			{
				luminosity = 2

				icon = 'tr_object_lader.dmi'
				desc = "You climb it."

				verb
				{
					Exit_Sewers()
					{
						set src in oview(2)
						usr.loc = locate(50,50,1)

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

			lader_b
			{
				luminosity = 2

				icon = 'tr_object_lader.dmi'
				desc = "You climb it."

				verb
				{
					Exit_Sewers()
					{
						set src in oview(2)
						usr.loc = locate(50,20,1)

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

	water
	{
		sewer
		{
			layer = 1
			icon = 'tr_water_sewer.dmi'
			desc = "Desgusting."
		}
	}

	walls_sewer
	{
		solid
		{
			icon = 'tr_wall_sewer_solid.dmi'
			desc = "Its a sewer Wall."
			density = 1
			opacity = 1
		}
		west_bottom
		{
			icon = 'tr_wall_sewer_west_bottom.dmi'
			desc = "Its a sewer wall."
		}


		east_bottom
		{
			icon = 'tr_wall_sewer_east_bottom.dmi'
			desc = "Its a sewer wall."
		}


		north_bottom
		{
			icon = 'tr_wall_sewer_north_bottom.dmi'
			desc = "Its a sewer wall."
		}


		south_bottom
		{
			icon = 'tr_wall_sewer_south_bottom.dmi'
			desc = "Its a sewer wall."
		}

		inner_ne_corner
		{
			icon = 'tr_wall_sewer_inner_ne_corner.dmi'
			desc = "Its a sewer wall."
		}

		inner_nw_corner
		{
			icon = 'tr_wall_sewer_inner_nw_corner.dmi'
			desc = "Its a sewer wall."
		}

		inner_se_corner
		{
			icon = 'tr_wall_sewer_inner_se_corner.dmi'
			desc = "Its a sewer wall."
		}

		inner_sw_corner
		{
			icon = 'tr_wall_sewer_inner_sw_corner.dmi'
			desc = "Its a sewer wall."
		}

		outer_ne_corner
		{
			icon = 'tr_wall_sewer_outer_ne_corner.dmi'
			desc = "Its a sewer wall."
		}

		outer_nw_corner
		{
			icon = 'tr_wall_sewer_outer_nw_corner.dmi'
			desc = "Its a sewer wall."
		}

		outer_se_corner
		{
			icon = 'tr_wall_sewer_outer_se_corner.dmi'
			desc = "Its a sewer wall."
		}

		outer_sw_corner
		{
			icon = 'tr_wall_sewer_outer_sw_corner.dmi'
			desc = "Its a sewer wall."
		}
	}
}
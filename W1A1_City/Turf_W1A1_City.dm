turf
{
	zone_lines
		city_to_forest
		{
			icon = 'ob_exit_arrow.dmi'
			dir = 1

			verb
			{
				Go_to_the_Forest()
				{
					set src in oview(2)
					usr.loc = locate((src.x - 25),1,3)

					usr << "You left the safe area."
					if(usr:move_rate <= 0)
						usr:move_rate += 1
					usr:safe = 0
				}
			}
		}

		city_to_farm
		{
			icon = 'ob_exit_arrow.dmi'
			dir = 4

			verb
			{
				Go_to_the_Farm()
				{
					set src in oview(2)
					usr.loc = locate(1,(src.y - 25),4)

					usr << "You left the safe area."
					if(usr:move_rate <= 0)
						usr:move_rate += 1
					usr:safe = 0
				}
			}
		}

		city_to_factory
		{
			icon = 'ob_exit_arrow.dmi'
			dir = 2

			verb
			{
				Go_to_the_Factory()
				{
					set src in oview(2)
					usr.loc = locate((src.x - 25),50,5)

					usr << "You left the safe area."
					if(usr:move_rate <= 0)
						usr:move_rate += 1
					usr:safe = 0
				}
			}
		}

		city_to_frost_field
		{
			icon = 'ob_exit_arrow.dmi'
			dir = 8

			verb
			{
				Go_to_the_Frost_Field()
				{
					set src in oview(2)
					usr.loc = locate(50,(src.y - 25),7)

					usr << "You left the safe area."
					if(usr:move_rate <= 0)
						usr:move_rate += 1
					usr:safe = 0
				}
			}
		}

	walls_city
	{
		Baracade
			icon = 'ob_baracade.dmi'
			density = 1

		East_T
			icon = 'tr_city_wall_ET2.dmi'
			density = 1
			opacity = 1

		East_West_Strait
			icon = 'tr_city_wall_EW2.dmi'
			density = 1
			opacity = 1

		North_East_Corner
			icon = 'tr_city_wall_NE2.dmi'
			density = 1
			opacity = 1

		North_South_Strait
			icon = 'tr_city_wall_NS2.dmi'
			density = 1
			opacity = 1

		North_T
			icon = 'tr_city_wall_NT2.dmi'
			density = 1
			opacity = 1

		North_West_Corner
			icon = 'tr_city_wall_NW2.dmi'
			density = 1
			opacity = 1

		South_East_Corner
			icon = 'tr_city_wall_SE2.dmi'
			density = 1
			opacity = 1

		South_T
			icon = 'tr_city_wall_ST2.dmi'
			density = 1
			opacity = 1

		South_West_Corner
			icon = 'tr_city_wall_SW2.dmi'
			density = 1
			opacity = 1

		West_T
			icon = 'tr_city_wall_WT2.dmi'
			density = 1
			opacity = 1

		Cross
			icon = 'tr_city_wall_XX2.dmi'
			density = 1
			opacity = 1
	}

	velvet_rope
		icon = 'ob_vel_rope.dmi'
		density = 1

	city
	{
		street
		{
			sidewalk
			{
				desc = "Side Walk"

				north_half
				{
					icon = 'tr_city_sidewalk_northdoor.dmi'
				}

				south_half
				{
					icon = 'tr_city_sidewalk_southdoor.dmi'
				}

				omni
				{
					icon = 'tr_city_sidewalk2.dmi'
				}


				east_half
					icon = 'tr_city_sidewalk_east.dmi'

				west_half
					icon = 'tr_city_sidewalk_west.dmi'
			}

			road
			{
				icon = 'tr_city_road.dmi'
				desc = "Road"
			}

			road_stripe_ns
			{
				icon = 'tr_city_road_stripeNS.dmi'
				desc = "Road"
			}

			road_stripe_ew
			{
				icon = 'tr_city_road_stripeEW.dmi'
				desc = "Road"
			}

			road_manhole
			{
				icon = 'tr_city_road_manhole.dmi'
				desc = "Road"

				verb
				{
					Enter_Sewers()
					{
						set src in oview(2)

						usr.Move(locate(25,30,2))

						usr << "You left the safe area."
						if(usr:move_rate <= 0)
							usr:move_rate += 1
						usr:safe = 0
					}
				}
			}

			Road_Manhole
			{
				icon = 'tr_city_road_manhole.dmi'
				desc = "Road"

				verb
				{
					Enter_Sewers()
					{
						set src in oview(2)

						usr.Move(locate(25,5,2))

						usr << "You left the safe area."
						if(usr:move_rate <= 0)
							usr:move_rate += 1
						usr:safe = 0
					}
				}
			}

			road_parkingstripe1
			{
				icon = 'tr_city_road_parkingstripe1.dmi'
				desc = "Road"
			}

			road_parkingstripe2
			{
				icon = 'tr_city_road_parkingstripe2.dmi'
				desc = "Road"
			}

			car
			{
				icon = 'tr_car_bettle.dmi'
				density = 1
			}
		}
	}
}
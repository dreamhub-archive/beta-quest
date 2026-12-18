turf
{
	//Only mobs can be bumped, this dummy
	//proc will prevent any walls from being bumped
	proc
		bumped()
			//do nothing

	DblClick()
		walk_to(usr,src,0,1)

	floor
	{
		dirt
		{
			dirt_floor
			{
				icon = 'TR_DIRT1.DMI'
				desc = "its dirt"
			}

			east_edge
			{
				icon = 'tr_dirt_edges_east.dmi'
				desc = "its dirt"
			}

			north_edge
			{
				icon = 'tr_dirt_edges_north.dmi'
				desc = "its dirt"
			}

			south_edge
			{
				icon = 'tr_dirt_edges_soutn.dmi'
				desc = "its dirt"
			}

			west_edge
			{
				icon = 'tr_dirt_edges_west.dmi'
				desc = "its dirt"
			}


			inside_lleft
			{
				icon = 'tr_dirt_turn_inside_lleft.dmi'
				desc = "its dirt"
			}

			inside_lright
			{
				icon = 'tr_dirt_turn_inside_lright.dmi'
				desc = "its dirt"
			}

			inside_uleft
			{
				icon = 'tr_dirt_turn_inside_uleft.dmi'
				desc = "its dirt"
			}

			inside_uright
			{
				icon = 'tr_dirt_turn_inside_uright.dmi'
				desc = "its dirt"
			}


			outside_lleft
			{
				icon = 'tr_dirt_turn_outside_lleft.dmi'
				desc = "its dirt"
			}

			outside_lright
			{
				icon = 'tr_dirt_turn_outside_lright.dmi'
				desc = "its dirt"
			}

			outside_uleft
			{
				icon = 'tr_dirt_turn_outside_uleft.dmi'
				desc = "its dirt"
			}

			outside_uright
			{
				icon = 'tr_dirt_turn_outside_uright.dmi'
				desc = "its dirt"
			}
		}


		wood
		{
			wood_floor
			{
				icon = 'tr_woodfloor.dmi'
				desc = "yup thats wood alright"
			}

			east_edge
			{
				icon = 'tr_floor_woodedge_east.dmi'
			}

			north_edge
			{
				icon = 'tr_floor_woodedge_north.dmi'
			}

			south_edge
			{
				icon = 'tr_floor_woodedge_south.dmi'
			}

			west_edge
			{
				icon = 'tr_floor_woodedge_west.dmi'
			}

		}

		tile_floor
		{
			icon = 'tr_floor_tile.dmi'
			desc = "Tile Floor"
		}

		carpet_drkred
		{
			icon = 'tr_floor_carpet_drkred.dmi'
			desc = "Carpet"
		}

		carpet_lightgreen
		{
			icon = 'tr_floor_carpet_ltgreen.dmi'
			desc = "Carpet"
		}

		carpet_white
		{
			icon = 'tr_floor_carpet_white.dmi'
			desc = "Carpet"
		}

		carpet_lightblue
		{
			icon = 'tr_floor_carpet_ltblue.dmi'
			desc = "Carpet"
		}

		carpet_orange
		{
			icon = 'tr_floor_carpet_orange.dmi'
			desc = "Carpet"
		}

		wood_floor
		{
			icon = 'tr_floor_wood1.dmi'
			desc = "its dirt"
		}

		checker_rw
		{
			icon = 'tr_floor_checker_rw.dmi'
			desc = "its dirt"
		}

		checker_bkw
		{
			icon = 'tr_floor_checker_bkw.dmi'
			desc = "its dirt"
		}

		brick_tan
			layer = TURF_LAYER - 1
			icon = 'tr_floor_brick_tan.dmi'

		brick_deepred
		{
			icon = 'tr_floor_brick_deepred.dmi'
			desc = "Oops"
		}

	}

	objects
	{
		stop
		{
			icon = 'tr_sign_stop.dmi'
			desc = "stop, you foo!"
		}

		bench
		{
			icon = 'tr_chair_benchmetal.dmi'
			desc = "nothing like a good sit"
		}

		red_stool
		{
			icon = 'tr_chair_stoolred.dmi'
			desc = "nothing like a good sit"
		}

		junk_low
		{
			icon = 'tr_city_objects.dmi'
			desc = "local city color"
		}

		junk_high
		{
			icon = 'tr_city_objects.dmi'
			layer = MOB_LAYER+1
			desc = "local city color"
		}

		streetlight
		{
			upperleft_streetlight
			{
				icon = 'tr_streetlight_ul.dmi'
				layer = MOB_LAYER+1
				desc = "Oops"
			}

			upperright_streetlight
			{
				icon = 'tr_streetlight_ur.dmi'
				layer = MOB_LAYER+1
				desc = "Oops"
			}

			lowerleft_streetlight
			{
				icon = 'tr_streetlight_ll.dmi'
				desc = "Oops"
			}

			lowerright_streetlight
			{
				icon = 'tr_streetlight_lr.dmi'
				desc = "Oops"
			}

		}
		signs_north
		{
			blank1
			{
				icon = 'tr_sign_northwall1.dmi'
				density = 1
				opacity = 1
			}

			blank2
			{
				icon = 'tr_sign_northwall2.dmi'
			}

			hospital1
			{
				icon = 'tr_sign_northwall_hospital1.dmi'
				density = 1
				opacity = 1
			}

			hospital2
			{
				icon = 'tr_sign_northwall_hospital2.dmi'
			}
		}

		counters
		{
			brown_left
			{
				icon = 'tr_counter_brown_left.dmi'
				density = 1
			}

			brown_center
			{
				icon = 'tr_counter_brown_center.dmi'
				density = 1
			}

			brown_right
			{
				icon = 'tr_counter_brown_right.dmi'
				density = 1
			}

			white_left
			{
				icon = 'tr_counter_white_left.dmi'
				density = 1
			}

			white_center
			{
				icon = 'tr_counter_white_center.dmi'
				density = 1
			}

			white_right
			{
				icon = 'tr_counter_white_right.dmi'
				density = 1
			}


			black_counter
			{
				icon = 'tr_city_salescounter_black.dmi'
				density = 1
			}

			wood_counter
			{
				icon = 'tr_city_salescounter_wood.dmi'
				density = 1
			}
		}

		construction_barrier
		{
			north1
			{
				icon = 'tr_construction_north_left1.dmi'
				density = 1
			}

			north2
			{
				icon = 'tr_construction_north_right1.dmi'
				density = 1
			}

			east1
			{
				icon = 'tr_construction_east_upper1.dmi'
				density = 1
			}

			east2
			{
				icon = 'tr_construction_east_lower1.dmi'
				density = 1
			}

			west1
			{
				icon = 'tr_construction_west_upper1.dmi'
				density = 1
			}

			west2
			{
				icon = 'tr_construction_west_lower1.dmi'
				density = 1
			}
		}
	}

	dirt_road
	{
		desc = "Its a simple dirt road"

		North_South
			icon = 'tr_road_dirt_NS.dmi'
		East_West
			icon = 'tr_road_dirt_EW.dmi'
	}

	stone_door
	{
		icon = 'tr_stonedoorarch.dmi'
		desc = "a big door"
		layer = MOB_LAYER+1
	}

	zone_2_teleporter
	{
		icon = 'tr_stonedoorarch.dmi'
		Entered(i)
			i:loc = locate(3,3,2)

	}


	grass
	{
		dirt
		{
			icon = 'TR_DIRT1.DMI'
			desc = "Oops"
		}

		dead
		{
			desc = "its dead alright"

			icon = 'tr_deadgrass1.dmi'
		}

		living
		{
			desc = "Its well kept"
			g1
				icon = 'tr_grass.dmi'
		}
	}

	Blank_Solid
	{
		density = 1
		opacity = 1
	}

	brickwall
	{
		icon = 'tr_wall_brick.dmi'
		desc = "Its a brick wall"
		density = 1
		opacity = 1
	}


	word_balloons
	{
		icon = 'work_balloon.dmi'
		desc = "I hold spoken icons"
	}
}
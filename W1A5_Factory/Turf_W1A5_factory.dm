turf
	zone_lines
		factory_to_city
		{
			icon = 'ob_exit_arrow.dmi'
			dir = 1

			verb
			{
				Go_to_the_City()
				{
					set src in oview(2)
					usr.loc = locate((src.x + 25),1,1)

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

	factory
		fire_pit
		{
			icon = 'tr_water_lava.dmi'
		}

		solid
		{
			density = 1
			opacity = 0
		}

		black
		{
			icon = 'black.dmi'
			desc = "Its quite a drop"
			density = 1
			opacity = 0
		}

		grate
		{
			icon = 'tr_chainlinkfloor.dmi'
			desc = "this is really high up!"
			density = 0
			opacity = 0
		}

		drop
		{
			icon = 'tr_metaldrop.dmi'
			desc = "this is really high up!"
			density = 1
			opacity = 0
		}

		metal_edge_east
		{
			icon = 'tr_metalledgee.dmi'
			desc = "this is really high up!"
			density = 0
			opacity = 0
		}

		metal_edge_north
		{
			icon = 'tr_metalledgen.dmi'
			desc = "this is really high up!"
			density = 0
			opacity = 0
		}

		metal_edge_nec
		{
			icon = 'tr_metalledgenec.dmi'
			desc = "this is really high up!"
			density = 0
			opacity = 0
		}

		metal_edge_nwc
		{
			icon = 'tr_metalledgenwc.dmi'
			desc = "this is really high up!"
			density = 0
			opacity = 0
		}

		metal_edge_south
		{
			icon = 'tr_metalledges.dmi'
			desc = "this is really high up!"
			density = 0
			opacity = 0
		}

		metal_edge_sec
		{
			icon = 'tr_metalledgesec.dmi'
			desc = "this is really high up!"
			density = 0
			opacity = 0
		}

		metal_edge_swc
		{
			icon = 'tr_metalledgeswc.dmi'
			desc = "this is really high up!"
			density = 0
			opacity = 0
		}

		metal_edge_west
		{
			icon = 'tr_metalledgew.dmi'
			desc = "this is really high up!"
			density = 0
			opacity = 0
		}
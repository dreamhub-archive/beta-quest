turf
{
	zone_lines
		forest_to_city
		{
			icon = 'ob_exit_arrow.dmi'
			dir = 2

			verb
			{
				Go_to_the_City()
				{
					set src in oview(2)
					usr.loc = locate((src.x + 25),100,1)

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

	trees
	{
		small_oak_tree
		{
			icon = 'npc_object_tree_small.dmi'
			density = 1
		}

		four_tile_pine
		{
			upper_left
			{
				icon = 'tr_tree_4pine_1.dmi'
				layer = MOB_LAYER + 1
			}

			upper_right
			{
				icon = 'tr_tree_4pine_2.dmi'
				layer = MOB_LAYER + 1
			}

			lower_left
			{
				icon = 'tr_tree_4pine_3.dmi'
				density = 1
				opacity = 1
			}

			lower_right
			{
				icon = 'tr_tree_4pine_4.dmi'
				density = 1
				opacity = 1
			}
		}

		four_tile_oak
		{
			upper_left
			{
				icon = 'tr_tree_4tile_1.dmi'
				layer = MOB_LAYER + 1
			}

			upper_right
			{
				icon = 'tr_tree_4tile_2.dmi'
				layer = MOB_LAYER + 1
			}

			lower_left
			{
				icon = 'tr_tree_4tile_3.dmi'
				density = 1
				opacity = 1
			}

			lower_right
			{
				icon = 'tr_tree_4tile_4.dmi'
				density = 1
				opacity = 1
			}
		}

		nine_tile_oak
		{
			a_upper_left
			{
				icon = 'tr_tree_9tile_1.dmi'
				layer = MOB_LAYER + 1
			}

			b_upper_center
			{
				icon = 'tr_tree_9tile_2.dmi'
				layer = MOB_LAYER + 1
			}

			c_upper_right
			{
				icon = 'tr_tree_9tile_3.dmi'
				layer = MOB_LAYER + 1
			}

			d_middle_left
			{
				icon = 'tr_tree_9tile_4.dmi'
				layer = MOB_LAYER + 1
			}

			e_middle_center
			{
				icon = 'tr_tree_9tile_5.dmi'
				layer = MOB_LAYER + 1
			}

			f_middle_right
			{
				icon = 'tr_tree_9tile_6.dmi'
				layer = MOB_LAYER + 1
			}

			g_lower_left
			{
				icon = 'tr_tree_9tile_7.dmi'
				density = 1
				opacity = 1
			}

			h_lower_center
			{
				icon = 'tr_tree_9tile_8.dmi'
				density = 1
				opacity = 1
			}

			i_lower_right
			{
				icon = 'tr_tree_9tile_9.dmi'
				density = 1
				opacity = 1
			}
		}

		nine_tile_oak2
		{
			a_upper_left
			{
				icon = 'tr_tree_a1.dmi'
				layer = MOB_LAYER + 1
			}

			b_upper_center
			{
				icon = 'tr_tree_a2.dmi'
				layer = MOB_LAYER + 1
			}

			c_upper_right
			{
				icon = 'tr_tree_a3.dmi'
				layer = MOB_LAYER + 1
			}

			d_middle_left
			{
				icon = 'tr_tree_a4.dmi'
				layer = MOB_LAYER + 1
			}

			e_middle_center
			{
				icon = 'tr_tree_a5.dmi'
				layer = MOB_LAYER + 1
			}

			f_middle_right
			{
				icon = 'tr_tree_a6.dmi'
				layer = MOB_LAYER + 1
			}

			g_lower_left
			{
				icon = 'tr_tree_a7.dmi'
				layer = MOB_LAYER + 1
			}

			h_lower_center
			{
				icon = 'tr_tree_a8.dmi'
				density = 1
				opacity = 1
			}

			i_lower_right
			{
				icon = 'tr_tree_a9.dmi'
				layer = MOB_LAYER + 1
			}
		}


	}

}
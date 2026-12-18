turf
	rope_up
		icon = 'tr_rope.dmi'

		verb
			Climb_Up()
				set src in oview(2)
				usr.loc = locate(10,30,4)

				usr << "You have entered Farmer Kill Bot's Farm."
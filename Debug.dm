mob
	verb
		Warp_To_Factory()
			src.loc = locate(25, 35, 5)

		Gimmy_Exp()
			set category = "CHEAT"
			usr.Award_EXP(100 * usr.level_total)

		Gimmy_Gold()
			set category = "CHEAT"
			usr.current_gp += 1000

		Kill_Me()
			set category = "CHEAT"
			set src in oview()
			usr.Move(locate(80, 85, 1))

		Report(M as mob in oview())
			set category = "CHEAT"
			usr << "HP: [M:current_hp] of: [M:constitution * 2 + M:hp]"

		Verb_List()
			set category = "CHEAT"
			var/i
			for(i=1,i<=usr.verbs.len,i++)
				usr << "[i]: [usr.verbs[i]]"

		Verb_List_b()
			set category = "CHEAT"
			var/V
			for(V in usr.verbs)
				usr << "-> [V]"


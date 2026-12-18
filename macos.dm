mob
	pc
		//Default associations for commands
		var/custom1 = "Punch"
		var/custom2 = "none"
		var/custom3 = "none"
		var/custom4 = "none"
		var/custom5 = "none"
		var/custom6 = "none"

		verb
			//Print out the current macro settings
			List_Macros()
				usr << "q = [custom1]"
				usr << "w = [custom2]"
				usr << "e = [custom3]"
				usr << "a = [custom4]"
				usr << "s = [custom5]"
				usr << "d = [custom6]"
				usr << "z = Say"
				usr << "x = Shout"
				usr << "c = Who"
				usr << "r = Target Nearest Monster"
				usr << "f = Target Nearest Player"
				usr << "c = Target Self"

			//Define a new macro
			Define_Macros()
				//Variables for the switch prompt
				var
					change_value
					change_text
					change_title
				//Variables for the selection for changing
				//the macros
				var
					list/macros = list("q", "w", "e", "a", "s", "d", "None")
					macro_text = "Which Macro would you like to change?"
					macro_default = "None"
					macro_title = "Define Macros"
					macro_pick = input(usr, macro_text, macro_title , macro_default) in macros

				//Find the user's selection
				switch(macro_pick)
					//User changed their mind.
					if("None")
						usr << "No changes made."
					//User picked this macro key
					if("q")
						//set the variables for the prompts
						change_title = "Define q"
						change_text = "Please enter the new command (Case sensitive)"
						change_value = custom1

						//prompt user and set the custom to their choice
						custom1 = input(usr, change_text, change_title, change_value) as null|text

						//Do not let users pick a macro for a macro
						//will result a infinite loop
						if(custom1 == "Custom1" || custom1 == "Custom2" || custom1 == "Custom3" || custom1 == "Custom4" || custom1 == "Custom5" || custom1 == "Custom6")
							usr << "Invalid macro, setting \"[macro_pick]\" to \"none\""
							custom1 = "none"
						//Valid selection, make the change.
						else
							usr << "Macro \"[macro_pick]\" set to \"[custom1]\""

					if("w")
						change_title = "Define w"
						change_text = "Please enter the new command (Case sensitive)"
						change_value = custom2
						custom2 = input(usr, change_text, change_title, change_value) as null|text

						if(custom2 == "Custom1" || custom2 == "Custom2" || custom2 == "Custom3" || custom2 == "Custom4" || custom2 == "Custom5" || custom2 == "Custom6")
							usr << "Invalid macro, setting \"[macro_pick]\" to \"none\""
							custom2 = "none"
						else
							usr << "Macro \"[macro_pick]\" set to \"[custom2]\""

					if("e")
						change_title = "Define e"
						change_text = "Please enter the new command (Case sensitive)"
						change_value = custom3
						custom3 = input(usr, change_text, change_title, change_value) as null|text

						if(custom3 == "Custom1" || custom3 == "Custom2" || custom3 == "Custom3" || custom3 == "Custom4" || custom3 == "Custom5" || custom3 == "Custom6")
							usr << "Invalid macro, setting \"[macro_pick]\" to \"none\""
							custom3 = "none"
						else
							usr << "Macro \"[macro_pick]\" set to \"[custom3]\""

					if("a")
						change_title = "Define a"
						change_text = "Please enter the new command (Case sensitive)"
						change_value = custom4
						custom4 = input(usr, change_text, change_title, change_value) as null|text

						if(custom4 == "Custom1" || custom4 == "Custom2" || custom4 == "Custom3" || custom4 == "Custom4" || custom4 == "Custom5" || custom4 == "Custom6")
							usr << "Invalid macro, setting \"[macro_pick]\" to \"none\""
							custom4 = "none"
						else
							usr << "Macro \"[macro_pick]\" set to \"[custom4]\""

					if("s")
						change_title = "Define s"
						change_text = "Please enter the new command (Case sensitive)"
						change_value = custom5
						custom5 = input(usr, change_text, change_title, change_value) as null|text

						if(custom5 == "Custom1" || custom5 == "Custom2" || custom5 == "Custom3" || custom5 == "Custom4" || custom5 == "Custom5" || custom5 == "Custom6")
							usr << "Invalid macro, setting \"[macro_pick]\" to \"none\""
							custom5 = "none"
						else
							usr << "Macro \"[macro_pick]\" set to \"[custom5]\""

					if("d")
						change_title = "Define d"
						change_text = "Please enter the new command (Case sensitive)"
						change_value = custom6
						custom6 = input(usr, change_text, change_title, change_value) as null|text

						if(custom6 == "Custom1" || custom6 == "Custom2" || custom6 == "Custom3" || custom6 == "Custom4" || custom6 == "Custom5" || custom6 == "Custom6")
							usr << "Invalid macro, setting \"[macro_pick]\" to \"none\""
							custom6 = "none"
						else
							usr << "Macro \"[macro_pick]\" set to \"[custom6]\""

			//Custom1() verb
			//mask to call a player defined verb
			Custom1()
				//Hide from commands list
				set hidden = 1
				//check if verb is set *OPTIONAL*
				if(custom1 == "none")
					usr << "You have nothing assigned to this macro!"

				//check if user has this verb or proc
				else if (hascall(usr,custom1))
					//They do, so we will call it
					call(usr,custom1)()
				else
					//They do not, so we do nothing
					usr << "You no longer have this command!"

			Custom2()
				set hidden = 1
				if(custom2 == "none")
					usr << "You have nothing assigned to this macro!"
				else if (hascall(usr,custom2))
					call(usr,custom2)()
				else
					usr << "You no longer have this command!"

			Custom3()
				set hidden = 1
				if(custom3 == "none")
					usr << "You have nothing assigned to this macro!"
				else if (hascall(usr,custom3))
					call(usr,custom3)()
				else
					usr << "You no longer have this command!"

			Custom4()
				set hidden = 1
				if(custom4 == "none")
					usr << "You have nothing assigned to this macro!"
				else if (hascall(usr,custom4))
					call(usr,custom4)()
				else
					usr << "You no longer have this command!"

			Custom5()
				set hidden = 1
				if(custom5 == "none")
					usr << "You have nothing assigned to this macro!"
				else if (hascall(usr,custom5))
					call(usr,custom5)()
				else
					usr << "You no longer have this command!"

			Custom6()
				set hidden = 1
				if(custom6 == "none")
					usr << "You have nothing assigned to this macro!"
				else if (hascall(usr,custom6))
					call(usr,custom6)()
				else
					usr << "You no longer have this command!"
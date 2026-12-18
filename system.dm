mob
	Login()
		if(client.key == "Salarn")
			usr << "Welcome GM [client.key] be good now."
			world << "GM [client.key] has entered the world."
			usr.verbs += /mob/GM/proc/Modify_Exp
			usr.verbs += /mob/GM/proc/Modify_Gold
			usr.verbs += /mob/GM/proc/Toggle_FreeMove
			usr.verbs += /mob/GM/proc/Toggle_Invun
			usr.verbs += /mob/GM/proc/Kick_Player
			usr.verbs += /mob/GM/proc/Summon_Character
			usr.verbs += /mob/GM/proc/saveInXML
			usr.verbs += /mob/GM/proc/write
			usr.verbs += /mob/GM/proc/dump
		..()

mob
	proc
		//src.vars CANNOT hold primatives such as the world "cat" or the number "9"
		writeVarsXML(L)
			var/V
			for(V in L)
				if((issaved(L[V])) && (initial(L[V]) != L[V]))
					var/X = L[V]  //needed since "[L[V]:len]" doesn't work
					//V is an object
					if(isobj(L[V]))
						text2file("<[V] type=\"obj\">[X:type]</[V]>", "[src.key].xml")
					//V is a mob
					else if(ismob(L[V]))
						text2file("<[V] type=\"mob\">[X:type]</[V]>", "[src.key].xml")
					//V is a turf
					else if(isturf(L[V]))
						text2file("<[V] type=\"turf\">[X:type]</[V]>", "[src.key].xml")
					//V is a area
					else if(isarea(L[V]))
						text2file("<[V] type=\"area\">[X:type]</[V]>", "[src.key].xml")
					//V is a verb
					else if (src.verbs.Find(L[V]))
						text2file("<[V] type=\"verb\">[X]</[V]>", "[src.key].xml")
					//V is a list not a variable
					else if(istype(L[V], /list))
						if(V != "vars" && X:len > 0)
							text2file("<[V] type=\"list\">", "[src.key].xml")
							src.writeListXML(L[V]);
							text2file("</[V]>", "[src.key].xml")
					//V is an unused variable
					else if (isnull(L[V]))
						text2file("<[V] type=\"null\"></[V]>", "[src.key].xml")
					//V is a number
					else if (isnum(L[V]))
						text2file("<[V] type=\"num\">[L[V]]</[V]>", "[src.key].xml")
					//V is text
					else if (istext(L[V]))
						text2file("<[V] type=\"text\">[L[V]]</[V]>", "[src.key].xml")
					else
						src << "Error, [V] did not parse!"

		//We will assume that all elements of a list should be saved
		writeListXML(L)
			var/V
			for(V in L)
				//V is an object
				if(isobj(V))
					text2file("<element type=\"obj\">[V:type]</element>", "[src.key].xml")
				//V is a mob
				else if(ismob(V))
					text2file("<element type=\"mob\">[V:type]</element>", "[src.key].xml")
				//V is a turf
				else if(isturf(V))
					text2file("<element type=\"turf\">[V:type]</element>", "[src.key].xml")
				//V is a area
				else if(isarea(V))
					text2file("<element type=\"area\">[V:type]</element>", "[src.key].xml")
				//V is a verb
				else if (src.verbs.Find(V))
					text2file("<element type=\"verb\">[V]</element>", "[src.key].xml")
				//V is a list not a variable
				else if(istype(L[V], /list))
					var/X = L[V]  //needed since "[L[V]:len]" doesn't work
					if(V != "vars" && X:len > 0)
						text2file("<[V] type=\"list\">", "[src.key].xml")
						src.writeListXML(L[V]);
						text2file("</[V]>", "[src.key].xml")
				//V is a number
				else if (isnum(V))
					text2file("<element type=\"num\">[V]]</element>", "[src.key].xml")
				//V is text
				else if (istext(V))
					text2file("<element type=\"text\">[V]</element>", "[src.key].xml")
				else
					src << "Error, [V] did not parse!"

mob
	GM
		//GM commands will work better with unique naming
		// of players.
		proc
			dump()
				set category = "GM"
				var/V
				for(V in vars)
					usr << "[V] = [vars[V]]"
			write()
				set category = "GM"
				var/savefile/F = new()
				var/txtfile = file("players/[ckey].txt")

				F[ckey] << usr

				fdel(txtfile)
				F.ExportText("/",txtfile)

			saveInXML()
				set category = "GM"
				text2file("<[src.key]>", "[src.key].xml")
				text2file("<Character>[src.name]", "[src.key].xml")
				src.writeVarsXML(src.vars)
				text2file("</Character>", "[src.key].xml")
				text2file("</[src.key]>", "[src.key].xml")

			Toggle_FreeMove()
				set category = "GM"
				src.move_rate = 0
				src << "You can now move freely."

			Toggle_Invun()
				set category = "GM"
				src.safe = 1;
				src << "You are safe from attack."

			Kick_Player()
				set category = "GM"
				var/list/people = new()
				people.Add("No One");
				for(var/mob/pc/M in world)
					if(M.client)
						people.Add(M);

				var/people_title = "GM Kick Player"
				var/people_text = "Please select a player to kick?"
				var/people_value = "No One"
				var/pick = input(src, people_text, people_title, people_value) in people

				if(pick != "No One")
					pick << "You have booted by a GM."
					var/mob/pc/M = pick
					M:Logout()

			Summon_Character()
				set category = "GM"
				var/list/people = new()
				people.Add("No One");
				for(var/mob/pc/M in world)
					if(M.client)
						people.Add(M);

				var/people_title = "GM Summon Player"
				var/people_text = "Please select a player to summon?"
				var/people_value = "No One"
				var/pick = input(src, people_text, people_title, people_value) in people

				if(pick != "No One")
					pick:loc = src.loc
					pick << "You have been summoned by a GM"

			Modify_Gold()
				set category = "GM"
				//ask the GM to pick a target
				var/list/people = new()
				people.Add("No One")
				for(var/mob/pc/M in view(src))
					if(M.client)
						people.Add(M)

				var/people_title = "GM Modify Gold"
				var/people_text = "Please select a target to modify?"
				var/people_value = "No One"
				var/pick = input(src, people_text, people_title, people_value) in people

				if(pick != "No One")
					var/change_title = "Enter New Amount of Gold."
					var/change_text = "[pick]'s current gold: [pick:current_gp]"
					var/change_value = "[pick:current_gp]"
					var/amount = input(src, change_text, change_title, change_value) as null|text

					amount = text2num(amount)
					if(amount != pick:exp_total)
						pick:current_gp = amount
						src << "[pick] has been modified"
					else
						src << "[pick] has not been modified"

			Modify_Exp()
				set category = "GM"
				//ask the GM to pick a target
				var/list/people = new()
				people.Add("No One")
				for(var/mob/pc/M in view(src))
					if(M.client)
						people.Add(M)

				var/people_title = "GM Modify Exp"
				var/people_text = "Please select a target to modify?"
				var/people_value = "No One"
				var/pick = input(src, people_text, people_title, people_value) in people

				if(pick != "No One")
					var/change_title = "Enter New Amount of Experiance."
					var/change_text = "[pick]'s current exp: [pick:exp_unspent] / [pick:exp_total]"
					var/change_value = "[pick:exp_total]"
					var/amount = input(src, change_text, change_title, change_value) as null|text

					amount = text2num(amount)
					if(amount > pick:exp_total)
						var/differance = amount - pick:exp_total
						pick:exp_unspent += differance
						pick:exp_total   += differance
						differance = (differance - (differance % 100)) / 100
						pick:level_unspent += differance
						pick:level_total   += differance
						src << "[pick] has been modified"
					else if (amount < pick:exp_total)
						var/differance = pick:exp_total - amount
						pick:exp_unspent -= differance
						pick:exp_total   -= differance
						differance /= 100
						pick:level_unspent -= differance
						pick:level_total   -= differance
						src << "[pick] has been modified"
					else
						src << "[pick] has not been modified"


mob
	pc
		verb
			Audit_Character()
				var/unEquip_A = /mob/pc/proc/Unequip_A
				call(unEquip_A)()

				//BASE STATS ARE USE ONLY FOR CALCULATING TRAINING COSTS
				//ATTRIBUTES
				usr:strength = usr:strength_base
				usr:speed    = usr:speed_base
				usr:constitution = usr:constitution_base
				usr:intelligence = usr:intelligence_base
				usr:luck = usr:luck_base

				//SECONDARY SKILLS
				usr:md  = usr:md_base  - 20 // melee damage (strenth + strength)
				usr:mab = usr:mab_base - 20 // melee attack bonus (strenth + speed)
				usr:mad = usr:mad_base - 20 // melee attack dodge (strength + luck)

				usr:rd  = usr:rd_base  - 20 // ranged damage (speed + luck)
				usr:rab = usr:rab_base - 20 // ranged attack bonus (speed + intelligence)
				usr:rad = usr:rad_base - 20 // ranged evasion bonus (speed + constitution)

				usr:mgd  = usr:mgd_base  - 20 // magic damage (intelligence + strength)
				usr:mgab = usr:mgab_base - 20 // magic accuracy bonus (intelligence + luck)
				usr:mgad = usr:mgad_base - 20 // magic attack dodge (luck + constitution)

				usr:pdr  = usr:pdr_base  - 20 // melee damage resistance (strength + constitution)
				usr:mgdr = usr:mgdr_base - 20 // magic damage resistance (intelligence + constitution)
				usr:km   = usr:km_base   - 20 // karma modifier (luck + luck)

				usr:ap = usr:ap_base - 20 //action points (speed + speed)
				usr:hp = usr:hp_base - 20 // hit points (constitution + constitution)
				usr:mp = usr:mp_base - 20 // mana points (intelligence + intelligence)

				//COMBAT SKILLS
				usr:hth_skl = usr:hth_skl_base - 20 //hand to hand skill
				usr:sla_skl = usr:sla_skl_base - 20 //slashing skill
				usr:prc_skl = usr:prc_skl_base - 20 //piercing skill
				usr:bsh_skl = usr:bsh_skl_base - 20 //bashing skill
				usr:thw_skl = usr:thw_skl_base - 20 //throwing skill
				usr:smg_skl = usr:smg_skl_base - 20 //small gun skill
				usr:bgg_skl = usr:bgg_skl_base - 20 //big gun skill

				//MAGIC SKILLS
				usr:fire_skl = usr:fire_skl_base - 20 //fire magic skill
				usr:erth_skl = usr:erth_skl_base - 20 //earth magic skill
				usr:watr_skl = usr:watr_skl_base - 20 //water magic skill
				usr:wind_skl = usr:wind_skl_base - 20 //wind magic skill
				usr:dark_skl = usr:dark_skl_base - 20 //dark magic skill
				usr:whte_skl = usr:whte_skl_base - 20 //light magic skill

				usr:ap_regen = usr:ap_regen_base
				usr:hp_regen = usr:hp_regen_base
				usr:mp_regen = usr:mp_regen_base

		proc
			Unequip_A()
			{
				var
					list
						equipped = list(usr:head,usr:arms,usr:hands,usr:chest,usr:legs,usr:feet,usr:R_hand,usr:L_hand,usr:misc_1,usr:misc_2,usr:misc_3,usr:misc_4)
					obj/I

				for(I in equipped)
					switch(I.wearable)
						if ("not")
							//
						if ("both")
							usr:R_hand = null
							usr:L_hand = null

						if ("ambi")
							if (I == usr:R_hand)
								usr:R_hand = null

							if (I == usr:L_hand)
								usr:L_hand = null
						if ("head")		usr:head = null
						if ("arms")		usr:arms = null
						if ("hands")	usr:hands = null
						if ("chest")	usr:chest = null
						if ("legs")		usr:legs = null
						if ("feet")		usr:feet = null
						if ("R_hand")
							usr:R_hand = null
							usr:attack_type = "Hand To Hand"
						if ("L_hand")	usr:L_hand = null
						if ("misc")
							if (I == misc_1)
								usr:misc_1 = null
							else if (I == misc_2)
								usr:misc_2 = null
							else if (I == misc_3)
								usr:misc_3 = null
							else if (I == misc_4)
								usr:misc_4 = null

					if(!"not")
						usr << "You unequip [I]"
					usr:unequip_mod(I)
					I:RemoveVerbs()
					I.Move(usr)
			}

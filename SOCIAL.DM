mob
{
	pc
	{
		verb
		{
			ask_to_join()
				set name = "Invite player to group"
				set src in oview()
				if(src.key) //if this is a player
					var/agree = input(src,"Would you like to join [usr]'s group?") in list("yes","no")
					if(agree == "yes")
						usr << "[src] agrees to join your group."
						src << "You join [usr]'s group."
						usr.group.Add(src) //add myself to his group
						src.group.Add(usr) //add him to my group
					else
						usr << "[src] refuses to join you."
						src << "You refuse to join [usr]."
				else //if this isn't a player
					usr << "You can't ask [src] to join."

			leave_group()
				set name = "Disband from group"
				var/i = 0 //a check to see how many members are in your group
				for(var/mob/M in src.group) //for every mob in my group
					M.group.Remove(src) //remove myself from his group
					src.group.Remove(M) //remove him from my group
					M << "[src] leaves the group."
					i++ //indicate there is a member in the group:
				if(i) //if you had any group members to begin with,
					src << "You leave the group."
				else
					src << "You aren't a part of any group."

			Toggle_Regen_MSGs()
			{
				if(show_ticks)
					show_ticks = 0
					usr << "You will no longer recive regen messages."
				else
					show_ticks = 1
					usr << "You will now recive regen messages."
			}

			Emote(T as text)
			{
				set category = "Social"
				view() << "[usr] [T]"
			}

			Say(T as text)
			{
				set category = "Social"
				view() << "[usr] says, \"[T]\""
			}

			Shout(T as text)
			{
				set category = "Social"
				world << "[usr] yells, \"[T]\""
			}

			Tell(T as text)
			{
				set src in oview()
				set category = "Social"
				view() << "[usr] tells [src], \"[T]\""
			}

			Whisper(T as text)
			{
				set src in oview()
				set category = "Social"
				src << "[usr] whispers, \"[T]\""
			}

			Smile()
			{
				set src in oview()
				set category = "Social"
				if(src)
					view() << "[usr] smiles at [src]."
				else
					view() << "[usr] smiles."
			}

			Bow()
			{
				set src in oview()
				set category = "Social"
				if(src)
					view() << "[usr] bows to [src]."
				else
					view() << "[usr] bows."
			}

			Grin()
			{
				set src in oview()
				set category = "Social"
				if(src)
					view() << "[usr] flashes a wicked grin at [src]."
				else
					view() << "[usr] displays an evil grin."
			}

			Kiss()
			{
				set src in oview()
				set category = "Social"
				if(get_dist(usr,src) <= 1)
					view() << "[usr] gives [src] a kiss."
				else
					view() << "[usr] blows [src] a kiss."
			}

			Wink()
			{
				set src in oview()
				set category = "Social"
				if(src)
					view() << "[usr] winks at [src]."
				else
					view() << "[usr] nictates."
			}

			Poke(M as mob in oview(1))
			{
				set category = "Social"
				view() << "[usr] pokes [M]."
			}

			Spit()
			{
				set src in oview()
				set category = "Social"
				if(src)
					view() << "[usr] spits on [src]."
				else
					view() << "[usr] spits in disgust."
			}

			Blush()
			{
				set category = "Social"
				view() << "[usr] blushes."
			}

			Giggle()
			{
				set category = "Social"
				view() << "[usr] giggles."
			}

			Chuckle()
			{
				set category = "Social"
				view() << "[usr] chuckles."
			}

			Who()
			{
				set category = "Social"
				var/mob/pc/M
				usr << "Players:"
				for(M as mob in world)
				{
					if(M.client)
					{
						if(M.key!=M.name) usr << " [M] ([M.key]) the level [M.level_total] [M.desc]."
						else usr << "[M] the level [M.level_total] [M.desc]."
					}
				}
			}
		}
	}
}
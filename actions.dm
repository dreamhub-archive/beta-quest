mob
{
	pc
	{
		verb
			Rest()
				set category = "Combat"
				if(Rest_())
					usr << "You rest for a moment. (<font color=red>[usr.current_ap]</font> / [usr.ap + usr.speed + usr.speed] Ap, <font color=green>[usr.current_hp]</font> / [usr.hp + usr.constitution + usr.constitution] Hp, [usr.current_mp] / [usr.mp + usr.intelligence + usr.intelligence] Mp)"
				else
					usr << "You don't have enough Action Points to rest."

			Meditate()
				set category = "Combat"
				if(Meditate_())
					usr << "You meditate for a moment. (<font color=red>[usr.current_ap]</font> / [usr.ap + usr.speed + usr.speed] Ap, [usr.current_hp] / [usr.hp + usr.constitution + usr.constitution] Hp, <font color=green>[usr.current_mp]</font> / [usr.mp + usr.intelligence + usr.intelligence] Mp)"
				else
					usr << "You don't have enough Action Points to meditate."
	}

	proc
	{
		Rest_()
		{
			if (src.APDrain(5))
				src.current_hp += 3
				if(src.current_hp > src.hp+src.constitution+src.constitution)
					src.current_hp = src.hp+src.constitution+src.constitution
				return 1
			else
				return 0
		}

		Meditate_()
		{
			if (src.APDrain(5))
				src.current_mp += 3
				if(src.current_mp > src.mp+src.intelligence+src.intelligence)
					src.current_mp = src.mp+src.intelligence+src.intelligence
				return 1
			else
				return 0
		}

		MPDrain(MPcost)
		{
			if (src.current_mp < MPcost)
				return 0
			else
				src.current_mp -= MPcost
				return 1
		}

		MPGain(MPgain)
		{
			src.current_mp += MPgain
			if(src.current_mp > src.mp+src.intelligence+src.intelligence)
				src.current_mp = src.hp+src.intelligence+src.intelligence
				src << "You Mana Points are maxed out!"
				return 1
			src << "You regain [MPgain] Mana Point(s)."
			return 1
		}

		HPDrain(HPcost)
		{
			src.current_hp -= HPcost
			//if(src.current_hp < src.hp+src.constitution+src.constitution)
			//	src.current_hp = -1
		}

		HPGain(HPgain)
		{
			src.current_hp += HPgain
			if(src.current_hp > src.hp+src.constitution+src.constitution)
				src.current_hp = src.hp+src.constitution+src.constitution
				src << "You Hit Points are maxed out!"
				return 1
			src << "You regain [HPgain] Hit Point(s)."
			return 1
		}

		APDrain(APcost)
		{
			if (src.current_ap < APcost)
				return 0
			else
				src.current_ap -= APcost
				return 1
		}

		GPDrain(GPcost)
		{
			//world << "usr: [usr] src: [src]"
			if (src.current_gp < GPcost)
				return 0
			else
				src.current_gp -= GPcost
				return 1
		}

		EXPDrain(EXPcost)
		{
			if (src.exp_unspent >= EXPcost)
				src.exp_unspent -= EXPcost
				src << "You spend [EXPcost] experience, [src.exp_unspent] experience left unspent."
				return 1
			else
				return 0
		}

		EXPGain(amount)
		{
			//world << "src: [src] usr: [usr]"
			if(amount > 0)
				src.exp_unspent += amount
				src.exp_total += amount
				src << "You gain [amount] experience."
				if (src.exp_total >= ((src.level_total + 1) * 100))
					src.level_total += 1
					src.level_unspent += 1
					src << "You are now level [src.level_total]."
			else
				src << "You learned nothing from killing that."
		}

		GPGain(amount)
		{
			src.current_gp += amount
			src << "You gain [amount] gold."
			return 1
		}

		Award_EXP(amount)
		{
			var
				groupsize = src:group.len
			if(groupsize > 0)
				var
					groupgld = round((amount + groupsize + 1) / 5)
					group_level_total = src:level_total
				//Find the total # of levels in the group
				for(var/mob/pc/M in src:group)
					group_level_total += M.level_total

				//Find out how much each exp each level of player gets
				var/groupExp = round((amount * (1 + groupsize * 0.30)) / group_level_total + 1)
				world << "[groupExp] =  [amount] * (1 + [groupsize] * 0.30)) / [group_level_total] + 1)"

				src.EXPGain(groupExp)
				src.GPGain(groupgld)
				for(var/mob/pc/M in src:group)
					M.EXPGain(groupExp)
					M.GPGain(groupgld)
			else
				src.EXPGain(round(amount / src.level_total))
				src.current_gp += round(amount / 5)
				src << "You gain [round(amount / 5)] gold."
		}
	}
}
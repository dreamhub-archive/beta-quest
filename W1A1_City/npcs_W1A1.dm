//Need to balnce the cost of skills/attributes/weapon skills
mob
{
	npc
	{
		safe = 1

		trainers
		{
			//Make Them Unkillable
			pdr = 999
			mgdr = 999

			proc
			{
/****************************************************************************************/
/***************************** ATTRIBUTE TRAINING ***************************************/
/****************************************************************************************/
				Train_in_Strength()
					set src in oview()
					set category = "Train"

					//world << "usr: [usr] src: [src]"  //usr = player src = trainer

					//Can the trainer train this trainee?
					if(src.strength <= usr:strength_base)
						usr << "You are already have better Strength than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round((usr:strength_base * 1.5) / usr.str)

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.strength += 1
							usr:strength_base += 1
							usr << "You increase your Strength to <font color=green>[usr.strength]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Strength."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.strength += 1
							usr:strength_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Strength to <font color=green>[usr.strength]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Strength."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Strength."

				Train_in_Speed()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.speed <= usr:speed_base)
						usr << "You are already have better Speed than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round((usr:speed_base * 1.5) / usr.spd)

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.speed += 1
							usr:speed_base += 1
							usr << "You increase your Speed to <font color=green>[usr.speed]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Speed."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.speed += 1
							usr:speed_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Speed to <font color=green>[usr.speed]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Speed."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Speed."

				Train_in_Constitution()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.constitution <= usr:constitution_base)
						usr << "You are already have better Constitution than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round((usr:constitution_base * 1.5) / usr.con)

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.constitution += 1
							usr:constitution_base += 1
							usr << "You increase your Constitution to <font color=green>[usr.constitution]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Constitution."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.constitution += 1
							usr:constitution_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Constitution to <font color=green>[usr.constitution]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Constitution."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Constitution."

				Train_in_Intelligence()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.intelligence <= usr:intelligence_base)
						usr << "You are already have better Intelligence than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round((usr:intelligence_base * 1.5) / usr.inl)

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.intelligence += 1
							usr:intelligence_base += 1
							usr << "You increase your Intelligence to <font color=green>[usr.intelligence]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Intelligence."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.intelligence += 1
							usr:intelligence_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Intelligence to <font color=green>[usr.intelligence]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Intelligence."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Intelligence."

				Train_in_Luck()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.luck <= usr:luck_base)
						usr << "You are already have better Luck than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round((usr:luck_base * 1.5) / usr.lck)

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.luck += 1
							usr:luck_base += 1
							usr << "You increase your Luck to <font color=green>[usr.luck]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Luck."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.luck += 1
							usr:luck_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Luck to <font color=green>[usr.luck]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Luck."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Luck."

/****************************************************************************************/
/******************************* SKILL TRAINING *****************************************/
/****************************************************************************************/

				Train_in_Melee_Damage()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.md <= usr:md_base)
						usr << "You are already have better Melee Damage than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round(usr:md_base / (usr.str + usr.str))

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.md += 1
							usr:md_base += 1
							usr << "You increase your Melee Damage to <font color=green>[usr.md]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Melee Damage."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.md += 1
							usr:md_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Melee Damage to <font color=green>[usr.md]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Melee Damage."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Melee Damage."

				Train_in_Melee_Attack_Bonus()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.mab <= usr:mab_base)
						usr << "You are already have better Melee Accuracy than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round(usr:mab_base / (usr.str + usr.spd))

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.mab += 1
							usr:mab_base += 1
							usr << "You increase your Melee Attack Bonus to <font color=green>[usr.mab]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Melee Attack Bonus."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.mab += 1
							usr:mab_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Melee Attack Bonus to <font color=green>[usr.mab]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Melee Attack Bonus."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Melee Attack Bonus."

				Train_in_Melee_Evasion()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.mad <= usr:mad_base)
						usr << "You are already have better Melee Evasion than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round(usr:mad_base / (usr.str + usr.lck))

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.mad += 1
							usr:mad_base += 1
							usr << "You increase your Melee Evasion to <font color=green>[usr.mad]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Melee Evasion."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.mad += 1
							usr:mad_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Melee Evasion to <font color=green>[usr.mad]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Melee Evasion."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Melee Evasion."

				Train_in_Ranged_Damage()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.rd <= usr:rd_base)
						usr << "You are already have better Ranged Damage than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round(usr:rd_base / (usr.spd + usr.lck))

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.rd += 1
							usr:rd_base += 1
							usr << "You increase your Ranged Damage to <font color=green>[usr.rd]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Ranged Damage."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.rd += 1
							usr:rd_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Ranged Damage to <font color=green>[usr.rd]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Ranged Damage."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Ranged Damage."

				Train_in_Ranged_Attack_Bonus()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.rab <= usr:rab_base)
						usr << "You are already have better Ranged Accuracy than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round(usr:rab_base / (usr.spd + usr.inl))

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.rab += 1
							usr:rab_base += 1
							usr << "You increase your Ranged Attack Bonus to <font color=green>[usr.rab]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Ranged Attack Bonus."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.rab += 1
							usr:rab_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Ranged Attack Bonus to <font color=green>[usr.rab]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Ranged Attack Bonus."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Ranged Attack Bonus."

				Train_in_Ranged_Evasion()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.rad <= usr:rad_base)
						usr << "You are already have better Ranged Evasion than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round(usr:rad_base / (usr.spd + usr.con))

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.rad += 1
							usr:rad_base += 1
							usr << "You increase your Ranged Evasion to <font color=green>[usr.rad]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Ranged Evasion."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.rad += 1
							usr:rad_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Ranged Evasion to <font color=green>[usr.rad]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Ranged Evasion."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Ranged Evasion."

				Train_in_Magic_Damage()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.mgd <= usr:mgd_base)
						usr << "You are already have better Magic Damage than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round(usr:mgd_base / (usr.inl + usr.str))

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.mgd += 1
							usr:mgd_base += 1
							usr << "You increase your Magic Damage to <font color=green>[usr.mgd]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Magic Damage."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.mgd += 1
							usr:mgd_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Magic Damage to <font color=green>[usr.mgd]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Magic Damage."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Magic Damage."

				Train_in_Magic_Attack_Bonus()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.mgab <= usr:mgab_base)
						usr << "You are already have better Magic Accuracy than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round(usr:mgab_base / (usr.inl + usr.lck))

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.mgab += 1
							usr:mgab_base += 1
							usr << "You increase your Magic Attack Bonus to <font color=green>[usr.mgab]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Magic Attack Bonus."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.mgab += 1
							usr:mgab_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Magic Attack Bonus to <font color=green>[usr.mgab]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Magic Attack Bonus."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Magic Attack Bonus."

				Train_in_Magic_Evasion()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.mgad <= usr:mgad_base)
						usr << "You are already have better Magic Evasion than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round(usr:mgad_base / (usr.lck + usr.con))

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.mgad += 1
							usr:mgad_base += 1
							usr << "You increase your Melee Evasion to <font color=green>[usr.mgad]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Magic Evasion."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.mgad += 1
							usr:mgad_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Magic Evasion to <font color=green>[usr.mgad]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Magic Evasion."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Magic Evasion."

				Train_in_Physical_Damage_Resistance()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.pdr <= usr:pdr_base)
						usr << "You are already have better Physical Damage Resistance than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round(usr:pdr_base / (usr.str + usr.con))

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.pdr += 1
							usr:pdr_base += 1
							usr << "You increase your Physical Damage Resistance to <font color=green>[usr.pdr]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Physical Damage Resistance."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.pdr += 1
							usr:pdr_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Physical Damage Resistance to <font color=green>[usr.pdr]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Physical Damage Resistance."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Physical Damage Resistance."

				Train_in_Magic_Damage_Resistance()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.mgdr <= usr:mgdr_base)
						usr << "You are already have better Magic Damage Resistance than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round(usr:mgdr_base / (usr.inl + usr.con))

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.mgdr += 1
							usr:mgdr_base += 1
							usr << "You increase your Magic Damage Resistance to <font color=green>[usr.mgdr]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Magic Damage Resistance."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.mgdr += 1
							usr:mgdr_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Melee Damage to <font color=green>[usr.mgdr]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Magic Damage Resistance."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Magic Damage Resistance."

				Train_in_Karma()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.km <= usr:km_base)
						usr << "You are already have better Karma than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round(usr:km_base / (usr.lck + usr.lck))

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.km += 1
							usr:km_base += 1
							usr << "You increase your Karma to <font color=green>[usr.km]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Karma."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.km += 1
							usr:km_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Karma to <font color=green>[usr.mab]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Karma."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Karma."

				Increase_Action_Points()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.ap <= usr:ap_base)
						usr << "You are already have more Action Points than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round(usr:ap_base / (usr.spd + usr.spd))

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.ap += 1
							usr:ap_base += 1
							usr << "You increase your Action Points to <font color=green>[usr.ap + usr.speed + usr.speed]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Action Points."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.ap += 1
							usr:ap_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Action Points to <font color=green>[usr.ap + usr.speed + usr.speed]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Action Points."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Action Points."

				Increase_Hit_Points()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.hp <= usr:hp_base)
						usr << "You are already have more Hit Points than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round(usr:hp_base / (usr.con + usr.con))

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.hp += 1
							usr:hp_base += 1
							usr << "You increase your Hit Points to <font color=green>[usr.hp + usr.constitution + usr.constitution]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Hit Points."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.hp += 1
							usr:hp_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Hit Points to <font color=green>[usr.hp + usr.constitution + usr.constitution]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Hit Points."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Hit Points."

				Increase_Mana_Points()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.mp <= usr:mp_base)
						usr << "You are already have more Mana Points than I do."
						return 1

					//How much exp does it take to train in this
					var/expcost = round(usr:mp_base / (usr.inl + usr.inl))

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.mp += 1
							usr:mp_base += 1
							usr << "You increase your Mana Points to <font color=green>[usr.mp + usr.intelligence + usr.intelligence]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Mana Points."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.mp += 1
							usr:mp_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your Mana Points to <font color=green>[usr.mp + usr.intelligence + usr.intelligence]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your Mana Points."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your Mana Points."

/****************************************************************************************/
/*************************** WEAPON SKILL TRAINING **************************************/
/****************************************************************************************/
				Train_in_Hand_to_Hand_Skill()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.hth_skl <= usr:hth_skl_base)
						usr << "You are already have more Hand to Hand skill than I do."
						return 1

					//How much exp does it cost to train?
					var/expcost = round(usr:hth_skl_base / usr.hth)
					var/trained = "Hand To Hand Skill"

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.hth_skl += 1
							usr:hth_skl_base += 1
							usr << "You increase you [trained] to <font color=green>[usr.hth_skl]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.hth_skl += 1
							usr:hth_skl_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your [trained] to <font color=green>[usr.hth_skl]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your [trained]."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."

				Train_in_Slashing_Skill()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.sla_skl <= usr:sla_skl_base)
						usr << "You are already have more Slashing skill than I do."
						return 1

					//How much exp does it cost to train?
					var/expcost = round(usr:sla_skl_base / usr.sla)
					var/trained = "Slashing Skill"

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.sla_skl += 1
							usr:sla_skl_base += 1
							usr << "You increase you [trained] to <font color=green>[usr.sla_skl]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.sla_skl += 1
							usr:sla_skl_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your [trained] to <font color=green>[usr.sla_skl]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your [trained]."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."

				Train_in_Piercing_Skill()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.prc_skl <= usr:prc_skl_base)
						usr << "You are already have more Piercing skill than I do."
						return 1

					//How much exp does it cost to train?
					var/expcost = round(usr:prc_skl_base / usr.prc)
					var/trained = "Piercing Skill"

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.prc_skl += 1
							usr:prc_skl_base += 1
							usr << "You increase you [trained] to <font color=green>[usr.prc_skl]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.prc_skl += 1
							usr:prc_skl_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your [trained] to <font color=green>[usr.prc_skl]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your [trained]."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."

				Train_in_Bashing_Skill()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.bsh_skl <= usr:bsh_skl_base)
						usr << "You are already have more Bashing skill than I do."
						return 1

					//How much exp does it cost to train?
					var/expcost = round(usr:bsh_skl_base / usr.bsh)
					var/trained = "Bashing Skill"

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.bsh_skl += 1
							usr:bsh_skl_base += 1
							usr << "You increase you [trained] to <font color=green>[usr.bsh_skl]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.bsh_skl += 1
							usr:bsh_skl_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your [trained] to <font color=green>[usr.bsh_skl]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your [trained]."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."

				Train_in_Throwing_Skill()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.thw_skl <= usr:thw_skl_base)
						usr << "You are already have more Throwing skill than I do."
						return 1

					//How much exp does it cost to train?
					var/expcost = round(usr:thw_skl_base / usr.thw)
					var/trained = "Throwing Skill"

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.thw_skl += 1
							usr:thw_skl_base += 1
							usr << "You increase you [trained] to <font color=green>[usr.thw_skl]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.thw_skl += 1
							usr:thw_skl_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your [trained] to <font color=green>[usr.thw_skl]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your [trained]."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."

				Train_in_Small_Guns_Skill()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.smg_skl <= usr:smg_skl_base)
						usr << "You are already have more Small Guns skill than I do."
						return 1

					//How much exp does it cost to train?
					var/expcost = round(usr:smg_skl_base / usr.smg)
					var/trained = "Small Guns Skill"

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.smg_skl += 1
							usr:smg_skl_base += 1
							usr << "You increase you [trained] to <font color=green>[usr.smg_skl]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.smg_skl += 1
							usr:smg_skl_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your [trained] to <font color=green>[usr.smg_skl]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your [trained]."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."

				Train_in_Big_Guns_Skill()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.bgg_skl <= usr:bgg_skl_base)
						usr << "You are already have more Big Guns skill than I do."
						return 1

					//How much exp does it cost to train?
					var/expcost = round(usr:bgg_skl_base / usr.bgg)
					var/trained = "Big Guns Skill"

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.bgg_skl += 1
							usr:bgg_skl_base += 1
							usr << "You increase you [trained] to <font color=green>[usr.bgg_skl]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.bgg_skl += 1
							usr:bgg_skl_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your [trained] to <font color=green>[usr.bgg_skl]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your [trained]."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."

/****************************************************************************************/
/**************************** MAGIC SKILL TRAINING **************************************/
/****************************************************************************************/
				Train_in_Fire_Magic_Skill()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.fire_skl <= usr:fire_skl_base)
						usr << "You are already have more Fire Magic skill than I do."
						return 1

					//How much exp does it cost to train?
					var/expcost = round(usr:fire_skl_base / usr.fire)
					var/trained = "Fire Magic Skill"

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.fire_skl += 1
							usr:fire_skl_base += 1
							usr << "You increase you [trained] to <font color=green>[usr.fire_skl]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.fire_skl += 1
							usr:fire_skl_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your [trained] to <font color=green>[usr.fire_skl]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your [trained]."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."

				Train_in_Earth_Magic_Skill()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.erth_skl <= usr:erth_skl_base)
						usr << "You are already have more Earth Magic skill than I do."
						return 1

					//How much exp does it cost to train?
					var/expcost = round(usr:erth_skl_base / usr.erth)
					var/trained = "Earth Magic Skill"

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.erth_skl += 1
							usr:erth_skl_base += 1
							usr << "You increase you [trained] to <font color=green>[usr.erth_skl]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.erth_skl += 1
							usr:erth_skl_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your [trained] to <font color=green>[usr.erth_skl]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your [trained]."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."

				Train_in_Water_Magic_Skill()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.watr_skl <= usr:watr_skl_base)
						usr << "You are already have more Water Magic skill than I do."
						return 1

					//How much exp does it cost to train?
					var/expcost = round(usr:watr_skl_base / usr.watr)
					var/trained = "Water Magic Skill"

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.watr_skl += 1
							usr:watr_skl_base += 1
							usr << "You increase you [trained] to <font color=green>[usr.watr_skl]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.watr_skl += 1
							usr:watr_skl_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your [trained] to <font color=green>[usr.watr_skl]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your [trained]."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."

				Train_in_Wind_Magic_Skill()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.wind_skl <= usr:wind_skl_base)
						usr << "You are already have more Wind Magic skill than I do."
						return 1

					//How much exp does it cost to train?
					var/expcost = round(usr:wind_skl_base / usr.wind)
					var/trained = "Wind Magic Skill"

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.wind_skl += 1
							usr:wind_skl_base += 1
							usr << "You increase you [trained] to <font color=green>[usr.wind_skl]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.wind_skl += 1
							usr:wind_skl_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your [trained] to <font color=green>[usr.wind_skl]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your [trained]."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."

				Train_in_Dark_Magic_Skill()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.dark_skl <= usr:dark_skl_base)
						usr << "You are already have more Dark Magic skill than I do."
						return 1

					//How much exp does it cost to train?
					var/expcost = round(usr:dark_skl_base / usr.dark)
					var/trained = "Dark Magic Skill"

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.dark_skl += 1
							usr:dark_skl_base += 1
							usr << "You increase you [trained] to <font color=green>[usr.dark_skl]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.dark_skl += 1
							usr:dark_skl_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your [trained] to <font color=green>[usr.dark_skl]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your [trained]."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."

				Train_in_Light_Magic_Skill()
					set src in oview()
					set category = "Train"

					//Can the trainer train this trainee?
					if(src.whte_skl <= usr:whte_skl_base)
						usr << "You are already have more Light Magic skill than I do."
						return 1

					//How much exp does it cost to train?
					var/expcost = round(usr:whte_skl_base / usr.whte)
					var/trained = "Light Magic Skill"

					//Don't charge the player if it costs less than 30 exp
					if(expcost < 30)
						if (usr.EXPDrain(expcost))
							usr.whte_skl += 1
							usr:whte_skl_base += 1
							usr << "You increase you [trained] to <font color=green>[usr.whte_skl]</font>."
						else
							usr << "You need <font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."
					//It costs more than 30 exp so we charge them
					else
						//How much gold does it take to train in this
						var/gpcost  = round(expcost / 2)

						//They have enough gold and exp
						if(usr.current_gp > gpcost && usr.exp_unspent > expcost)
							usr.GPDrain(gpcost)
							usr.EXPDrain(expcost)
							usr.whte_skl += 1
							usr:whte_skl_base += 1
							usr << "You pay <font color=green>[gpcost]</font> gold and <font color=green>[expcost]</font> experience to increase your [trained] to <font color=green>[usr.whte_skl]</font>."
						//They don't have enough gold
						else if(usr.current_gp < gpcost)
							usr << "You need </font color=red>[gpcost - usr.current_gp]</font> more gold to increase your [trained]."
						//They don't have enough exp
						else
							usr << "You need </font color=red>[expcost - usr.exp_unspent]</font> more experience to increase your [trained]."
			}
		}

		shop_keepers
		{
			verb
			{
				Buy()
				{
					set src in oview()
					var
						help_text = "What would you like to buy?"
						prompt_title = "Items for sale."
						obj/item = input(usr, prompt_title, help_text, null) in contents

					if(item.value == -1)
						usr << "Thanks for looking."
					else
						switch(alert("Do you want to buy a(n) [item]?\nA(n) [item.attack_type] item\nCost: [item.value] Gold\n[item.desc]","Buying from the [src]","Yes","No"))
							if("Yes")
								if(usr.GPDrain(item.value))
									new item.type(usr)
									usr << "You buy [item]."
								else
									usr << "You can't afford to buy [item]."
							else
								usr << "Thanks for looking."
				}

				Sell()
				{
					set src in oview()

					if(usr.contents.len > 0)
						var
							help_text = "What would you like to sell?"
							prompt_title = "Your Items."

							obj/item = input(usr, prompt_title, help_text, null) in usr.contents

						switch(alert("Do you want to sell [item.desc]?\nWorth: [round(item.value / 2)] Gold","Selling to the [src]","Yes","No"))
							if("Yes")
								if(usr.GPGain(round(item.value * 0.5)))
									usr.contents -= item
									usr << "You sell [item]"
							else
								usr << "Thanks for visiting."
					else
						usr << "You have nothing to sell."
				}
			}

/****************************************************************************************/
/**************************** ACTUALLY SHOP KEEPERS *************************************/
/****************************************************************************************/
			Melee
			{
				icon = 'npc_oger.dmi'
				New()
					..()
					current_hp = 20
					AI()

				proc
					AI()
					{
						contents += new/obj/Piercing/Butter_Knife
						contents += new/obj/Piercing/Wooden_Spear
						contents += new/obj/Piercing/Switch_Blade
						contents += new/obj/Piercing/Steel_Kryss
						contents += new/obj/Piercing/Assassian_Dagger
						contents += new/obj/Piercing/Ivory_Lance

						contents += new/obj/Slashing/Wooden_Sword
						contents += new/obj/Slashing/Fencing_Rapier
						contents += new/obj/Slashing/Steel_Broadsword
						contents += new/obj/Slashing/Ember_Sword
						contents += new/obj/Slashing/Steel_Axe

						contents += new/obj/Bashing/Wooden_Club
						contents += new/obj/Bashing/Wooden_Bat
						contents += new/obj/Bashing/Billy_Club
						contents += new/obj/Bashing/Cleric_Mace
						contents += new/obj/Bashing/Steel_Beam

						contents += new/obj/Nothing
					}
			}

			Ranged
			{
				icon = 'npc_scientist.dmi'
				New()
					..()
					current_hp = 20
					AI()

				proc
					AI()
					{
						contents += new/obj/Small_Gun/Training_Pistol
						contents += new/obj/Small_Gun/Old_Uzi
						contents += new/obj/Small_Gun/Stock_Rifle
						contents += new/obj/Small_Gun/Green_Laser_Pistol
						contents += new/obj/Small_Gun/Glock_Pistol
						contents += new/obj/Small_Gun/Jimbo_Gun

						contents += new/obj/Big_Gun/AK_47
						contents += new/obj/Big_Gun/Grenade_Launcher
						contents += new/obj/Big_Gun/Mini_Gun
						contents += new/obj/Big_Gun/Bazooka
						contents += new/obj/Big_Gun/Shot_Gun

						contents += new/obj/ammo/Hollow_Point_Rounds
						contents += new/obj/ammo/Armor_Piercing_Rounds

						contents += new/obj/Nothing
					}
			}

			Martial
			{
				icon = 'npc_catgirl.dmi'
				New()
					..()
					current_hp = 20
					AI()

				proc
					AI()
					{
						contents += new/obj/Hand_to_Hand/Wolf_Stance
						contents += new/obj/Hand_to_Hand/Tiger_Stance
						contents += new/obj/Hand_to_Hand/Bear_Stance
						contents += new/obj/Hand_to_Hand/Oak_Stance
						contents += new/obj/Hand_to_Hand/Snake_Stance

						contents += new/obj/Throwing/Short_Bow
						contents += new/obj/Throwing/Throwing_Daggers
						contents += new/obj/Throwing/Throwing_Axes
						contents += new/obj/Throwing/Box_of_Grenades
						contents += new/obj/Throwing/Shurikins

						contents += new/obj/Nothing
					}
			}

			Arms
			{
				icon = 'npc_orc.dmi'
				New()
					..()
					current_hp = 20
					AI()

				proc
					AI()
					{
						contents += new/obj/arms/Cloth_Sleeves
						contents += new/obj/arms/Dark_Silk_Sleeves
						contents += new/obj/arms/Soft_Leather_Bracers
						contents += new/obj/arms/Green_Weave_Bracers
						contents += new/obj/arms/Scale_Arm_Guards
						contents += new/obj/Nothing
					}
			}

			Chest
			{
				icon = 'npc_robot.dmi'
				New()
					..()
					current_hp = 20
					AI()

				proc
					AI()
					{
						contents += new/obj/chest/Cotton_T_Shirt
						contents += new/obj/chest/Soft_Leather_Tunic
						contents += new/obj/chest/Studded_Leather_Tunic
						contents += new/obj/chest/Woolen_Healer_Robe
						contents += new/obj/chest/Tie_Dyed_Robe
						contents += new/obj/Nothing
					}
			}

			Feet
			{
				icon = 'npc_townfolk1.dmi'
				New()
					..()
					current_hp = 20
					AI()

				proc
					AI()
					{
						contents += new/obj/feet/Soft_Leather_Boots
						contents += new/obj/feet/Athletic_Running_Shoes
						contents += new/obj/feet/Work_Boots
						contents += new/obj/feet/Bunny_Slippers
						contents += new/obj/feet/Cloth_Foot_Wraps
						contents += new/obj/Nothing
					}
			}

			Supplies
			{
				icon = 'npc_nurse.dmi'
				New()
					..()
					current_hp = 20
					AI()

				proc
					AI()
					{
						contents += new/obj/gear/Wooden_Torch
						contents += new/obj/gear/Minor_Heal_Potion
						contents += new/obj/gear/Minor_Mana_Potion
						contents += new/obj/gear/Stone_of_Return
						contents += new/obj/gear/Fleet_Foot_Potion
						contents += new/obj/Nothing
					}
			}

			Hands
			{
				icon = 'npc_scientist.dmi'
				New()
					..()
					current_hp = 20
					AI()

				proc
					AI()
					{
						contents += new/obj/hands/Rubber_Gloves
						contents += new/obj/hands/Soft_Leather_Gloves
						contents += new/obj/hands/Ice_Fingered_Gloves
						contents += new/obj/hands/Studded_Leather_Gloves
						contents += new/obj/hands/Scale_Gloves
						contents += new/obj/Nothing
					}
			}

			Head
			{
				icon = 'npc_stupid.dmi'
				New()
					..()
					current_hp = 20
					AI()

				proc
					AI()
					{
						contents += new/obj/head/Base_Ball_Cap
						contents += new/obj/head/Silk_Turban
						contents += new/obj/head/Bunny_Ears
						contents += new/obj/head/Leather_Skull_Cap
						contents += new/obj/head/Chainmail_Coif
						contents += new/obj/Nothing
					}
			}

			Legs
			{
				icon = 'npc_santa.dmi'
				New()
					..()
					current_hp = 20
					AI()

				proc
					AI()
					{
						contents += new/obj/legs/Cloth_Leggings
						contents += new/obj/legs/Denim_Pants
						contents += new/obj/legs/Soft_Leather_Leggings
						contents += new/obj/legs/Red_Weave_Leggings
						contents += new/obj/legs/Chainmail_Leggings
						contents += new/obj/Nothing
					}
			}

			Misc
			{
				icon = 'npc_monster.dmi'
				New()
					..()
					current_hp = 20
					AI()

				proc
					AI()
					{
						contents += new/obj/misc/Minor_Red_Gem
						contents += new/obj/misc/Minor_Yellow_Gem
						contents += new/obj/misc/Minor_Necklace_of_Regeneration
						contents += new/obj/misc/Minor_Soul_Earrings
						contents += new/obj/misc/Cracked_Monocle
						contents += new/obj/misc/Swiss_Army_Knife
						contents += new/obj/misc/Minor_Necklace_of_Haste
						contents += new/obj/shield/Wooden_Shield
						contents += new/obj/shield/Steel_Shield
						contents += new/obj/shield/Soul_Shield
						contents += new/obj/Nothing
					}
			}

			Spells_and_Scrolls
			{
				icon = 'npc_townfolk1.dmi'

				New()
					..()
					current_hp = 20
					AI()

				proc
					AI()
					{
						contents += new/obj/scrolls/Scroll_of_Heal
						contents += new/obj/scrolls/Scroll_of_Life_Drain
						contents += new/obj/scrolls/Scroll_of_Fire_Bolt
						contents += new/obj/scrolls/Scroll_of_Suffocate
						contents += new/obj/scrolls/Scroll_of_Dehydrate
						contents += new/obj/scrolls/Scroll_of_Rock_Shower
						contents += new/obj/scrolls/Scroll_of_Summon_Soul_and_Body
						contents += new/obj/scrolls/Scroll_of_Temper_Weapon
						contents += new/obj/scrolls/Scroll_of_Air_Buffer
						contents += new/obj/scrolls/Scroll_of_Soul_Barrier
						contents += new/obj/scrolls/Scroll_of_Stone_Skin
						contents += new/obj/scrolls/Scroll_of_Brain_Boil
						contents += new/obj/scrolls/Scroll_of_Dark_Whispers
						contents += new/obj/scrolls/Scroll_of_Poison_Blood
						contents += new/obj/scrolls/Scroll_of_Haste
						contents += new/obj/scrolls/Scroll_of_Lava_Field
						contents += new/obj/scrolls/Scroll_of_Mist_of_Illusion
						contents += new/obj/scrolls/Scroll_of_Quicksand
						contents += new/obj/scrolls/Scroll_of_Shock_of_Steam
						contents += new/obj/scrolls/Scroll_of_Sand_Blast
						contents += new/obj/Nothing
					}
			}
		}

		Trainer
		{
			Retired_Adventurer
			{
				//Adjust these values to control max training from this mob
				//ATTRIBUTES
				strength = 20
				speed = 20
				constitution = 20
				intelligence = 20
				luck = 20

				//SECONDARY SKILLS
				md  = 30 // melee damage (strenth + strength)
				mab = 30 // melee attack bonus (strenth + speed)
				mad = 30 // melee attack dodge (strength + luck)

				rd  = 30 // ranged damage (speed + luck)
				rab = 30 // ranged attack bonus (speed + intelligence)
				rad = 30 // ranged evasion bonus (speed + constitution)

				mgd  = 30 // magic damage (intelligence + strength)
				mgab = 30 // magic accuracy bonus (intelligence + luck)
				mgad = 30 // magic attack dodge (luck + constitution)

				pdr  = 30 // melee damage resistance (strength + constitution)
				mgdr = 30 // magic damage resistance (intelligence + constitution)
				km   = 30 // karma modifier (luck + luck)

				ap = 40 //action points (speed + speed)
				hp = 40 // hit points (constitution + constitution)
				mp = 40 // mana points (intelligence + intelligence)

				//COMBAT SKILLS
				hth_skl = 40 //hand to hand skill
				sla_skl = 40 //slashing skill
				prc_skl = 40 //piercing skill
				bsh_skl = 40 //bashing skill
				thw_skl = 40 //throwing skill
				smg_skl = 40 //small gun skill
				bgg_skl = 40 //big gun skill

				//MAGIC SKILLS
				fire_skl = 40 //fire magic skill
				erth_skl = 40 //earth magic skill
				watr_skl = 40 //water magic skill
				wind_skl = 40 //wind magic skill
				dark_skl = 40 //dark magic skill
				whte_skl = 40 //light magic skill

				New()
					..()
					current_hp = 20
					AI()

				proc
					AI()
					{
						verbs += /mob/npc/trainers/proc/Train_in_Strength
						verbs += /mob/npc/trainers/proc/Train_in_Speed
						verbs += /mob/npc/trainers/proc/Train_in_Constitution
						verbs += /mob/npc/trainers/proc/Train_in_Intelligence
						verbs += /mob/npc/trainers/proc/Train_in_Luck

						verbs += /mob/npc/trainers/proc/Increase_Hit_Points
						verbs += /mob/npc/trainers/proc/Increase_Action_Points
						verbs += /mob/npc/trainers/proc/Increase_Mana_Points

						verbs += /mob/npc/trainers/proc/Train_in_Melee_Damage
						verbs += /mob/npc/trainers/proc/Train_in_Melee_Attack_Bonus
						verbs += /mob/npc/trainers/proc/Train_in_Melee_Evasion

						verbs += /mob/npc/trainers/proc/Train_in_Ranged_Damage
						verbs += /mob/npc/trainers/proc/Train_in_Ranged_Attack_Bonus
						verbs += /mob/npc/trainers/proc/Train_in_Ranged_Evasion

						verbs += /mob/npc/trainers/proc/Train_in_Magic_Damage
						verbs += /mob/npc/trainers/proc/Train_in_Magic_Attack_Bonus
						verbs += /mob/npc/trainers/proc/Train_in_Magic_Evasion

						verbs += /mob/npc/trainers/proc/Train_in_Physical_Damage_Resistance
						verbs += /mob/npc/trainers/proc/Train_in_Magic_Damage_Resistance
						verbs += /mob/npc/trainers/proc/Train_in_Karma

						verbs += /mob/npc/trainers/proc/Train_in_Bashing_Skill
						verbs += /mob/npc/trainers/proc/Train_in_Big_Guns_Skill
						verbs += /mob/npc/trainers/proc/Train_in_Hand_to_Hand_Skill
						verbs += /mob/npc/trainers/proc/Train_in_Piercing_Skill
						verbs += /mob/npc/trainers/proc/Train_in_Small_Guns_Skill
						verbs += /mob/npc/trainers/proc/Train_in_Slashing_Skill
						verbs += /mob/npc/trainers/proc/Train_in_Throwing_Skill

						verbs += /mob/npc/trainers/proc/Train_in_Fire_Magic_Skill
						verbs += /mob/npc/trainers/proc/Train_in_Wind_Magic_Skill
						verbs += /mob/npc/trainers/proc/Train_in_Water_Magic_Skill
						verbs += /mob/npc/trainers/proc/Train_in_Earth_Magic_Skill
						verbs += /mob/npc/trainers/proc/Train_in_Light_Magic_Skill
						verbs += /mob/npc/trainers/proc/Train_in_Dark_Magic_Skill
					}

				icon = 'npc_d.dmi'
				desc = "A man who has seen too much combat and death."
			}
		}

		townfolk
		{
			//Make Them Unkillable
			pdr = 999
			mgdr = 999

			Nurse
			{
				icon = 'npc_nurse.dmi'
				desc = "A friendly nurse."

				current_hp = 20

				verb
					Medical_Attention()
					{
						set src in oview()
						usr << "I'll fix you right up!"
						usr.current_hp = usr.hp + usr.constitution + usr.constitution
						usr.current_mp = usr.mp + usr.intelligence + usr.intelligence
						usr << "The [src] heals you fully. ([usr.current_ap] / [usr.ap + usr.speed + usr.speed] Ap, <font color=green>[usr.current_hp]</font> / [usr.hp + usr.constitution + usr.constitution] Hp, [usr.current_mp] / [usr.mp + usr.intelligence + usr.intelligence] Mp)"
					}
			}
		}
	}
}
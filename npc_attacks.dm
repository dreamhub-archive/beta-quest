mob
{
	npc
	{
		attack
		{
			//Like PC Move() but with out
			//the message on failure
			Move()
			{
				if (src.current_ap > 0)
					src.current_ap -= 1
					return ..()
			}

			proc
				track(target)
				{
					return step_towards(src,target)
				}

			//Only thing that can bump
			Bump(loc)
				//if the attack is hitting something that we want to be hit
				if(loc:hitable)
					loc:bumped(tohit, damage, mtohit, mdamage, flick, atk_type, desc)
					current_ap = 0
				//if its hitting something that isn't to be hit
				else
					src.loc = loc:loc

			strength = 0
			speed = 0
			constitution = 0
			intelligence = 0
			luck = 0
			exp_unspent = 0

			density = 1

			var
				owner
				target
				tohit
				damage
				mtohit
				mdamage
				flick
				atk_type

			default
			{
				ap = 5
				current_hp = 1
				hitable = 0

				New(owne, targe, tohi, damag, mtohi, mdamag, rang, ico, flic, des, atk_typ)
					owner = owne
					target = targe
					tohit = tohi
					damage = damag
					mtohit = mtohi
					mdamage = mdamag
					current_ap = rang
					icon = ico
					flick = flic
					desc = des
					atk_type = atk_typ

					//world << "owner: [owner] target: [target] tohit: [tohit] damage: [damage] mtohit: [mtohit] mdamage: [mdamage] icon: [icon] flick: [flic] desc: [desc] current_ap: [rang] atk_type: [atk_type]"
					spawn()
						AI()
					..()

				proc
					AI()
					{
						while(1)
						{
							if(!track(target))
								if (exp_unspent > 0)
									owner:Award_EXP(exp_unspent)
								del(src)
							if(current_ap < 1)
								if (exp_unspent > 0)
									owner:Award_EXP(exp_unspent)
								del(src)
							sleep(1)
						}
					}
			}
		}
	}
}

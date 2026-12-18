/* DEAD CODE

proc
    isvar(atom/reference as anything, variable)
        if(reference.vars.Find(variable))
            return 1
        else
            return 0


mob
  var/atom/dest
  DblClick()
    walk_to(usr,src,1,5)
    usr.dest = src

turf
  Entered()
    if(src.dest)
      if(get_dist(src,src.dest) <= 1) walk(src,0)
    ..()



Take from PC.DM, before I was able to track equiped vs. unequppied stats
		proc
		{
			Can_Train()
				if(head == null && arms == null && hands == null && chest == null && legs == null && feet == null && R_hand == null && L_hand == null)
					return 1
				else
					src << "You must unequip before training."
					return 0
		}

Taken from world.dm from when I screwed up and left the cheats on =(
	proc
		cheat_check()
			if (src.level_total >= 50)
				src << "You have cheated, sorry!. Lowering you to level 5"
				//var/unEquip_A = /mob/pc/proc/Unequip_A
				//call(unEquip_A)()

				src:head = null
				src:arms = null
				src:hands = null
				src:chest = null
				src:legs = null
				src:feet = null
				src:R_hand = null
				src:L_hand = null
				src:misc_1 = null
				src:misc_2 = null
				src:misc_3 = null
				src:misc_4 = null

				src:level_total = 5
				src:level_unspent = 5
				src.exp_total = 500
				src.exp_unspent = 500
				src.current_gp = 100

				//ATTRIBUTES
				src:strength_base = 10
				src:speed_base = 10
				src:constitution_base = 10
				src:intelligence_base = 10
				src:luck_base = 10

				//SECONDARY SKILLS
				src:md_base  = 20 // melee damage (strenth + strength)
				src:mab_base = 20 // melee attack bonus (strenth + speed)
				src:mad_base = 20 // melee attack dodge (strength + luck)

				src:rd_base  = 20 // ranged damage (speed + luck)
				src:rab_base = 20 // ranged attack bonus (speed + intelligence)
				src:rad_base = 20 // ranged evasion bonus (speed + constitution)

				src:mgd_base  = 20 // magic damage (intelligence + strength)
				src:mgab_base = 20 // magic accuracy bonus (intelligence + luck)
				src:mgad_base = 20 // magic attack dodge (luck + constitution)

				src:pdr_base  = 20 // melee damage resistance (strength + constitution)
				src:mgdr_base = 20 // magic damage resistance (intelligence + constitution)
				src:km_base   = 20 // karma modifier (luck + luck)

				src:ap_base = 20 //action points (speed + speed)
				src:hp_base = 20 // hit points (constitution + constitution)
				src:mp_base = 20 // mana points (intelligence + intelligence)

				//COMBAT SKILLS
				src:hth_skl_base = 20 //hand to hand skill
				src:sla_skl_base = 20 //slashing skill
				src:prc_skl_base = 20 //piercing skill
				src:bsh_skl_base = 20 //bashing skill
				src:thw_skl_base = 20 //throwing skill
				src:smg_skl_base = 20 //small gun skill
				src:bgg_skl_base = 20 //big gun skill

				//MAGIC SKILLS
				src:fire_skl_base = 20 //fire magic skill
				src:erth_skl_base = 20 //earth magic skill
				src:watr_skl_base = 20 //water magic skill
				src:wind_skl_base = 20 //wind magic skill
				src:dark_skl_base = 20 //dark magic skill
				src:whte_skl_base = 20 //light magic skill

				src:ap_regen_base = 0
				src:hp_regen_base = 0
				src:mp_regen_base = 0

				//ATTRIBUTES
				src:strength = 10
				src:speed = 10
				src:constitution = 10
				src:intelligence = 10
				src:luck = 10

				//SECONDARY SKILLS
				src:md  = 0 // melee damage (strenth + strength)
				src:mab = 0 // melee attack bonus (strenth + speed)
				src:mad = 0 // melee attack dodge (strength + luck)

				src:rd  = 0 // ranged damage (speed + luck)
				src:rab = 0 // ranged attack bonus (speed + intelligence)
				src:rad = 0 // ranged evasion bonus (speed + constitution)

				src:mgd  = 0 // magic damage (intelligence + strength)
				src:mgab = 0 // magic accuracy bonus (intelligence + luck)
				src:mgad = 0 // magic attack dodge (luck + constitution)

				src:pdr  = 0 // melee damage resistance (strength + constitution)
				src:mgdr = 0 // magic damage resistance (intelligence + constitution)
				src:km   = 0 // karma modifier (luck + luck)

				src:ap = 0 //action points (speed + speed)
				src:hp = 0 // hit points (constitution + constitution)
				src:mp = 0 // mana points (intelligence + intelligence)

				//COMBAT SKILLS
				src:hth_skl = 0 //hand to hand skill
				src:sla_skl = 0 //slashing skill
				src:prc_skl = 0 //piercing skill
				src:bsh_skl = 0 //bashing skill
				src:thw_skl = 0 //throwing skill
				src:smg_skl = 0 //small gun skill
				src:bgg_skl = 0 //big gun skill

				//MAGIC SKILLS
				src:fire_skl = 0 //fire magic skill
				src:erth_skl = 0 //earth magic skill
				src:watr_skl = 0 //water magic skill
				src:wind_skl = 0 //wind magic skill
				src:dark_skl = 0 //dark magic skill
				src:whte_skl = 0 //light magic skill

				src:ap_regen = 0
				src:hp_regen = 0
				src:mp_regen = 0
*/
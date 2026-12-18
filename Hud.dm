
obj
	hud
		White_Square
			layer=MOB_LAYER+50
			icon='White_Square.dmi'
			screen_loc = "SOUTH, WEST"

mob
	pc
		verb
			Toggle_Screen_Meters()
				if(show_meter)
					client.screen -= src.HAPmeters
					show_meter = 0
				else
					client.screen += src.HAPmeters
					show_meter = 1

					//for(var/obj/hud/I in src.client.screen)//Loops over all types in /obj/hud/items
					//	del(I)//deletes them

					//client.screen += new/obj/hud/White_Square(src.client)

mob
	var/tmp
		obj/meters/HAPmeters

	New()
		HAPmeters = new
		..()

obj
	meters
	{
		icon = 'meters.dmi'
		layer = MOB_LAYER + 51
		screen_loc = "SOUTH, WEST"

		var
			obj/meter/HP_meter/HPM
			obj/meter/AP_meter/APM
			obj/meter/MP_meter/MPM

		New()
			..()
			src.HPM = new
			src.APM = new
			src.MPM = new

		proc
			Update()
			{
				src.HPM.Update()
				overlays -= HPM
				overlays += HPM
				src.APM.Update()
				overlays -= APM
				overlays += APM
				src.MPM.Update()
				overlays -= MPM
				overlays += MPM
			}
	}

	meter
		var
			num = 0
			width = 30

		HP_meter
		{
			layer = MOB_LAYER + 51
			icon = 'meter_HP.dmi'
			icon_state = "0" //that's zero, not ( ) or O
		}

		AP_meter
		{
			layer = MOB_LAYER + 51
			icon = 'meter_AP.dmi'
			icon_state = "0" //that's zero, not ( ) or O
		}

		MP_meter
		{
			layer = MOB_LAYER + 51
			icon = 'meter_MP.dmi'
			icon_state = "0" //that's zero, not ( ) or O
		}

		proc
			Update()
			{
				if(num < 0) //if the meter is negative
					num = 0 //set it to zero
				else if(num > width) //if the meter is over 100%
					num = width //set it to 100%
				src.icon_state = "[round(src.num)]"
			}
mob
	animation
		Fire_Ball_Up
			var/i

			icon = 'at_fireball.dmi'

			layer = MOB_LAYER + 1
			density = 0

			New()
				spawn(1)
					AI()
				..()

			proc
				AI()
					//world << "Hi, I'm a Fire Ball [height]"
					for(i=0, i<3, i++)
					{
						step(src,NORTH)
						sleep(5)
					}

					for(i=0, i<3, i++)
					{
						step(src,SOUTH)
						sleep(5)
					}

					del(src)




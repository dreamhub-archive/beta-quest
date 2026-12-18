world
	view = 9
	hub = "Salarn.BetaQuest"

	/var/W1A2_count = 0  //Sewer Monster Total
	/var/W1A3_count = 0  //Forest Monster Total
	/var/W1A4_count = 0  //Farm Monster Total
	/var/W1A5_count = 0  //Factory Monster Total
	/var/W1A6_count = 0  //Deep Sewer Monster Total
	/var/W1A7_count = 0  //Frost Field Monster Total

	New()
		spawn(10)
			WorldTick()
		..()

	proc
		//World Tick
		//This will regen HP/MP/AP for players and monsters
		//every ten seconds (PCs on 10s, mobs on 5s)
		WorldTick()
		{
			//world << "WorldTick() Starting"
			while(1)
			{
				RegenPCs()
				sleep(50)
				RegenMOBs()
				sleep(50)
			}
		}

		//proc to refresh the players MP/AP/HP
		RegenPCs()
		{
			//world << "RegenPCs() Starting"
			var/mob/pc/M
			for(M in world)
				//Action Point Regen (Everyone gets 18 base + 1/10 of their max ap)
				M.current_ap += 18 + M.ap_regen + round((M.ap + M.speed + M.speed) / 10)
				if(M.current_ap > M.ap + M.speed + M.speed)
					M.current_ap = M.ap + M.speed + M.speed
				//Hit Point Regen (Everyone gets 0 base + 1/20 of their max hp)
				M.current_hp += M.hp_regen + round((M.hp + M.constitution + M.constitution) / 20)
				if(M.current_hp > M.hp + M.constitution + M.constitution)
					M.current_hp = M.hp + M.constitution + M.constitution
				if(M.current_hp < 0)
					M.current_hp = 0
				//Magic Point Regen (Everyone gets 0 base + 1/10 of their max mp)
				M.current_mp += M.mp_regen + round((M.mp + M.intelligence + M.intelligence) / 10)
				if(M.current_mp > M.mp + M.intelligence + M.intelligence)
					M.current_mp = M.mp + M.intelligence + M.intelligence
				if(M.current_mp < 0)
					M.current_mp = 0
				//if the client wants constant updates
				if(M.show_ticks)
					M << "   Regen: [M.current_ap] / [M.ap + M.speed + M.speed] Ap, [M.current_hp] / [M.hp + M.constitution + M.constitution] Hp, [M.current_mp] / [M.mp + M.intelligence + M.intelligence] Mp."
		}

		//proc to refresh the monster MP/AP/HP
		RegenMOBs()
		{
			//world << "RegenMOBs() Starting"
			var/mob/monster/M
			for(M in world)
				M.current_ap += 20 + M.ap_regen
				if(M.current_ap > M.ap + M.speed + M.speed)
					M.current_ap = M.ap + M.speed + M.speed
				//Hit Point Regen (Everyone gets 0 base + 1/20 of their max hp)
				M.current_hp += M.hp_regen + round((M.hp + M.constitution + M.constitution) / 20)
				if(M.current_hp > M.hp + M.constitution + M.constitution)
					M.current_hp = M.hp + M.constitution + M.constitution
				if(M.current_hp < 0)
					M.current_hp = 0
				//Magic Point Regen (Everyone gets 0 base + 1/10 of their max mp)
				M.current_mp += M.mp_regen + round((M.mp + M.intelligence + M.intelligence) / 10)
				if(M.current_mp > M.mp + M.intelligence + M.intelligence)
					M.current_mp = M.mp + M.intelligence + M.intelligence
				if(M.current_mp < 0)
					M.current_mp = 0
		}


/********
 Character saving base code by Deadron, modified by Salarn.

 This automatically handles saving and loading player mobs.
 Also player mobs are saved when the player logs out.
 This also saves the player and their last location on the map.
 ***********/
#include <deadron/characterhandling>



// How many characters is a player allowed to have?
client/base_num_characters_allowed = 5


/***
 Turning off automatic features
 ------------------------------
 By default, the CharacterHandling library automatically loads and saves characters
 for you. There are settings that will turn off the automatic behavior if you wish.

 client/base_autoload_character = 0
 ----------------------------------
 This turns off auto-loading when a player logs in.
 Whenever you do want the player to load a character, call that player's
 client.base_ChooseCharacter() function.

 client/base_autosave_character = 0
 ----------------------------------
 This turns off auto-saving when a player logs out.
 If you turn off auto-saving or also want to save at other times, use
 the player's client.base_SaveMob() function, as shown in the save_me()
 verb below.

 client/base_autodelete_mob = 0
 ------------------------------
 This stops the library from deleting the player's mob after they log out.
 Without this, the mob will stay in the game until you delete it yourself.

 mob/base_save_location = 0
 ------------------------------
 This turns off the location saving, which means you will need to manually
 place the mob after it is read in from the savefile.

 Uncomment one or more of the following lines to turn off a feature.
***/
// client/base_autoload_character = 0
// client/base_autosave_character = 0
// client/base_autodelete_mob = 0
mob/base_save_location = 0


/***
 Specifying the mob type
 -----------------------
 When a new character needs to be created, the CharacterHandling library
 creates a mob of type world.mob and logs the player into it.

 You can choose any mob type and anything you want with this mob.

 This example sets the default mob to /mob/creating_character.
 When the player is logged into the creating_character class, they are asked
 questions about their character's attributes.  When they are done, a new
 mob is created with those attributes and the player is logged into it.

 This is just one possible way you could do things.  It's provided as an example.
 None of it is required for the library to work.
***/
world/mob = /mob/creating_character



/***********
 Example character creation
 --------------------------
 The code below gives an example of setting up a character.
 This is just to give you ideas for how you can do it yourself.
************/
mob/creating_character
	base_save_allowed = 0	// If player quits before choosing, don't want to save this mob.

	Login()
		// Spawn here to avoid problems with calling prompts during login.
		spawn(1)
			src.CreateCharacter()

	proc/CreateCharacter()
		// Get the character information from them.  (You would probably want to do with this a browser page.)
		var/prompt_title = "New Character"
		var/help_text = "What do you want to name the character?"
		var/default_value = "Name"
		var/char_name = input(src, help_text, prompt_title, default_value) as null|text

		if (!char_name)
			// Guess they don't want to create a new character after all, so send them to choose a character.
			client.base_ChooseCharacter()
			return

		// Make sure there isn't already a character named that.
		// Character names are stored as ckey, so get the ckey version of the name.
		var/ckey_name = ckey(char_name)
		var/list/characters = client.base_CharacterNames()
		if (characters.Find(ckey_name))
			alert("You already have a character named that! Please choose another name.")
			src.CreateCharacter()
			return

		var/list/classes = list("Cat Girl", "Cowboy", "Crazy", "Elf", "Robot", "MetaMage", "Street Fighter", "Quaker", "Vampire", "Werewolf", "Monster", "Magic Knight", "Violent Youth", "Mad Scientist", "Pirate", "Super Hero"/*, "Lad", "Uber"*/)
		help_text = "Which race would you like to be?"
		default_value = "Cat Girl"
		var/char_class = input(src, help_text, prompt_title, default_value) in classes

		// Okay we have enough information, so it's time to create the character and switch the player to it.
		var/mob/new_mob
		switch(char_class)
			if ("Cat Girl")			new_mob = new /mob/pc/ch_catgirl()
			if ("Elf")				new_mob = new /mob/pc/ch_elf()
			if ("Cowboy")			new_mob = new /mob/pc/ch_cowboy()
			if ("Crazy")			new_mob = new /mob/pc/ch_crazy()
			if ("Robot")			new_mob = new /mob/pc/ch_robot()
			if ("MetaMage") 		new_mob = new /mob/pc/ch_metamage()
			if ("Street Fighter")	new_mob = new /mob/pc/ch_streetfighter()
			if ("Quaker")			new_mob = new /mob/pc/ch_quaker()
			if ("Vampire")			new_mob = new /mob/pc/ch_vampire()
			if ("Werewolf")			new_mob = new /mob/pc/ch_werewolf()
			if ("Monster")			new_mob = new /mob/pc/ch_monster()
			if ("Magic Knight")		new_mob = new /mob/pc/ch_magicknight()
			if ("Violent Youth")	new_mob = new /mob/pc/ch_violentyouth()
			if ("Mad Scientist")	new_mob = new /mob/pc/ch_madscientist()
			if ("Pirate")			new_mob = new /mob/pc/ch_pirate()
			if ("Super Hero")		new_mob = new /mob/pc/ch_superhero()
			//if ("Lad")				new_mob = new /mob/pc/ch_lad()  //hidden
			//if ("Uber")				new_mob = new /mob/pc/ch_uber() //hidden

		// Set the attributes.
		new_mob.name = char_name

		// Now switch the player client over to the new mob and delete myself since I'm no longer needed.
		src.client.mob = new_mob
		var/turf/first_location = locate(50, 50, 1)
		new_mob.Move(first_location)
		new_mob.verbs += /obj/proc/Punch
		del(src)


mob
	Logout()
		src:dither = new()
		..()

	Login()
		current_ap = 20
		src.loc = locate(50, 50, 1)
		..()

		//it was a pc, reset its density
		src:density = 1
		//Wait a half second for some code to catch up
		sleep(5)

		src << "You have entered a safe area."
		src:safe = 1

		del src:enemy_marker
		del src:enemy_health
		del src:enemy_health_b

		src:enemy = null
		if(src:move_rate > 0)
			src:move_rate -= 1
		src << "You no longer have a target."

		src.loc = locate(50, 50, 1)

		// This is just here for this sample, to make it clear which mob you've logged into.
		sample_report()
		src << browse(file("help.html"), "window=Help")

	proc
		sample_report()
			world << "[src] has entered the world."
			src << "<BR><BR>"
			src << "\blue You are [src.name], the level [src.level_total] [src.desc]."
			src << "\blue You have [src.exp_unspent] unspent experience and need [(src.level_total + 1) * 100 - src.exp_total] more to reach level [src.level_total + 1]."
			if(src:show_meter)
				client.screen += src.HAPmeters
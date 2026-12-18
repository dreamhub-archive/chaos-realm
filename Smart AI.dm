mob
	New()//when a mob is created
		sleep(20)
		if(isnull(src.client))//if it's not human
			ai_random_wander()//wander
			return..()//continue on with normal New() (create and whatnot)
		else
			return..()
mob
	proc//core procs for the system

		ai_random_wander()//random wander if no mobs are in range to attack
			if(src.key)//if the source is human
				return//don't call the rest
			else
				walk_rand(src,5)//walk randomly with 5 lag
				src.ai_run_away()//checks for run away
				spawn(10)//delay for one tick
					ai_random_wander()//wander some more


		ai_run_away()//used for checking to see if it should run or attack
			if(src.client)
				return
			else
				for(var/mob/M in oview(4,src))//loops over all mobs within 5 tiles of the monster
					if(M.client)//if the mob is human
						if(get_dist(src,M) <= 4 && src.powerlevel < M.powerlevel)//if the player is close, and the monster is weaker
							walk_away(src,M,4,4)//run away
						else
							src.ai_walk_to()//calls the walk_to (for attacking) proc
					else
						continue//if it's a monster keep looping

		ai_walk_to()
			if(src.client)
				return 0
			else
				for(var/mob/M in oview(4,src))
					if(M.client)
						if(get_dist(src,M) <= 4)//within 5 tiles
							walk_to(src,M,1,4)//walk to the player
							ai_check_dist(src,M)//checks distance
							break//stops the loop
						else
							continue
					else
						continue

		ai_check_dist(mob/attacker,mob/defender)
			if(attacker.client)
				return
			else
				if(get_dist(attacker,defender) <= 1)//if the monster is one tile away from the player
					attacker.attack(defender)//attack!
				else
					return

		attack(mob/defender)
			var/damage = punchstrength+kickstrength/rand(1,10)//sets the damage variable to a random number between 1 and 10
			defender << "You take [damage] damage!"
			if(defender.powerlevel <= 0)//if no health is left
				src.death(defender)//death
			if(!src.client)//it it's not human
				sleep(10)
				src.ai_random_wander()//wander

		death(mob/player)//handles death
			src << "You kill [player]!"
			player << "You have been killed!"
			player.loc = locate(75,75,10)
			//relocates the player to a random location
			player.powerlevel = initial(powerlevel)//resets health
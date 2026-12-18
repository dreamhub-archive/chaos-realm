mob
	var
		lifecycle_delay = 10
		movement_probability = 50


	Move()
		if (isDead())
			return 0
		return ..()

	proc
		Attack(mob/M)
			var/damage = powerlevel
			sleep(7)
			M.TakeDamage(src, damage)
		TakeDamage(mob/attacker, damage)
			if (istype(src, /mob/other))
				usr << "<font color=red>No..."
			if(src.npp == 1)
				usr << "You cannot attack in here"
			else
				if(src.npp == 0|1)
					src.powerlevel -= attacker.punchstrength
					flick("attack",attacker)
					attacker.powerlevel += rand(0,1)
					attacker.random = rand(1,4)
					if(src.powerlevel >= 1)
						if(attacker.random == 1)
							view(8) << "<font color = blue><i>[attacker.name] punches [src]."
						if(attacker.random == 2)
							view(8) << "<font color = blue><i>[attacker.name] kicks [src]."
						if(attacker.random == 3)
							view(8) << "<font color = blue><i>[attacker.name] uppercuts [src]."
						if(attacker.random == 4)
							view(8) << "<font color = blue><i>[attacker.name] sweeps [src]'s feet."






		isDead()
			if (move == 0)
				return 1
			return 0

		LifeCycle()
			if (client || isDead())
				return 1

			if (prob(movement_probability))
				step_rand(src)

			spawn(lifecycle_delay)
				LifeCycle()



		FlightLearn()
			if(usr.level >= 5)
				if(usr.flightlearn == 0)
					usr.flightlearn = 1
					usr.contents += new /obj/bukujutsu
					usr << "<center><font color = red><b><i>You learned to Fly!</font>"
				else
					usr.maxpowerlevel += 0
			else
				usr.maxpowerlevel += 0


		AuraTechLearn()
			if(usr.level >= 20)
				if(usr.auratechlearn == 0)
					usr.auratech = "Aquired"
					usr.auratechlearn = 1
					usr << "<center><font color = red><b><i>You learned to Control Your Power Level!</font>"
					usr.contents += new /obj/aura
				else
					usr.maxpowerlevel += 0
			else
				usr.maxpowerlevel += 0

		AuraMake()
			if(usr.level >= 50)
				if(usr.aura == 0||usr.aura == null)
					usr.contents+=new/obj/auracolorer
					alert("You will now be able to choose your aura color.")
					usr.underlays -= /obj/whiteaura
					usr.aura = 1
					var/cred = input("How much red do you want in your aura? (0,0,0 = Black Aura, 255,255,255 = White Aura)") as num
					var/cgreen = input("How much green do you want in your aura? (0,0,0 = Black Aura, 255,255,255 = White Aura)") as num
					var/cblue = input("How much blue do you want in your aura? (0,0,0 = Black Aura, 255,255,255 = White Aura)") as num
					usr.customred = cred
					usr.customgreen = cgreen
					usr.customblue = cblue



		techcheck()
			if(usr.powerlevel >= usr.maxpowerlevel)
				usr.powerlevel += 0
			if(usr.powerlevel < usr.maxpowerlevel)
				if(usr.tech == 0)
					usr.powerlevel += 0
				if(usr.tech == 1)
					usr.powerlevel += 1
					sleep(5)
					usr.techcheck()






		FocusLearn()

			if (usr.level >=30)
				if (usr.bangtechlearn==0)
					usr.contents += new /obj/Renzuko
					usr << "<center><font color = red><b><i>You learned Continual Ki Blast!</font>"
					usr.bangtechlearn=1
			if(usr.level >= 10)
				if(usr.focustechlearn == 0)
					usr.focustech = "Aquired"
					usr.focustechlearn = 1
					usr.focused = 0
					usr << "<center><font color = red><b><i>You learned how to Focus Your Power!</font>"
					usr.contents += new /obj/focus
				else
					usr.maxpowerlevel += 0
			else
				usr.maxpowerlevel += 0




		Die()

			if(src.powerlevel <= 0)
				if(src.npp == 1||src.npp == null)
					src << "<b>You feel like your about to die, but the letters <i>N P P</i> appear in your brain."
				if(src.npp == 0)
					src.trainpl = (src.maxpowerlevel * 1.5)
					src.trainpl = round(src.trainpl)
					if(src.race == "Saibaman")
						usr.zenni += 100
						usr << "<b>You gained 100 zenni and 5 exp!"
						usr.exp+=5
						levelcheck()
						src.loc=locate(0,0,0)
						sleep(100)
						new /mob/monsters/saibaman(locate(54,178,2))
						del(src)
					if(src.race == "Saiya-jin")
						usr.zenni += 2500
						usr << "<b>You gained 2500 zenni and 25 exp!"
						usr.exp+=25
						levelcheck()
						src.loc=locate(0,0,0)
						sleep(2000)
						new /mob/monsters/Raditz(locate(18,143,2))
						del(src)
					if(src.race == "Perfect Cell")
						usr.zenni += 2000
						usr << "<b>You gained 2000 zenni and 50 exp!"
						usr.exp+=50
						levelcheck()
						src.loc=locate(0,0,0)
						src.random = rand(1,5)
					if(src.race == "Buu (NPC)")
						usr.zenni += 5000
						usr << "<b>You gained 5000 zenni and 50 exp!"
						usr.exp+=50
						levelcheck()
						src.loc=locate(0,0,0)
						src.random = rand(1,5)
					if(src.race == "Saiya-jin Prince")
						usr.zenni += 50000
						usr << "<b>You gained 50000 zenni and 1000 exp!"
						usr.exp+=1000
						levelcheck()
						src.loc=locate(0,0,0)
						src.random = rand(1,5)
						if(src.random == 5)
							switch(input("You are worthy of my attack. Do you wish to learn 'Big Bang Attack'?", "Vegeta", text) in list ("Yes","No"))
								if("Yes")
									usr.contents += new /obj/BigBang
									alert("You learn Big Bang attack!")
									usr.kame = 0
						sleep(2000)
						new /mob/monsters/Vegeta(locate(47,115,8))
					else
						if(src.race == "Android")

							src << "<b>You get blown to pieces, and you begin to get built by Dr. Gero!"
							if(src.gotdb1==1)
								src.gotdb1=0
								new /obj/dragonballs/earth1(locate(src.x,src.y,src.z))
							if(src.gotdb2==1)
								src.gotdb2=0
								new /obj/dragonballs/earth2(locate(src.x,src.y,src.z))
							if(src.gotdb3==1)
								src.gotdb3=0
								new /obj/dragonballs/earth3(locate(src.x,src.y,src.z))
							if(src.gotdb4==1)
								src.gotdb4=0
								new /obj/dragonballs/earth4(locate(src.x,src.y,src.z))
							if(src.gotdb5==1)
								src.gotdb5=0
								new /obj/dragonballs/earth5(locate(src.x,src.y,src.z))
							if(src.gotdb6==1)
								src.gotdb6=0
								new /obj/dragonballs/earth6(locate(src.x,src.y,src.z))
							if(src.gotdb7==1)
								src.gotdb7=0
								new /obj/dragonballs/earth7(locate(src.x,src.y,src.z))
							checkchips
							if(src.chips>0)
								src.chips-=1
								new /obj/Androidchip(locate(src.x,src.y,src.z))
								goto checkchips
							if(src.haschip==1)

								new /obj/Androidchip(locate(src.x,src.y,src.z))
								src.haschip=0
							src.loc=locate(75,75,10)
							src.dead=1
							src<<"You have been sent here to wait while Dr. Gero rebuilds you."
							sleep(1000)
							src.loc=locate(75,75,2)
							src.dead=0
						else
							if(src.dead == 1)
								src << "You have died again!"
								src.icon_state = ""
								src.spar = 0
								src.dead = 1
								src.safe = 1
								src.ko = 0

								src.grav = 0
								src.density = 1
								src.powerlevel = src.maxpowerlevel
								if(src.gotdb1==1)
									src.gotdb1=0
									new /obj/dragonballs/earth1(locate(src.x,src.y,src.z))
								if(src.gotdb2==1)
									src.gotdb2=0
									new /obj/dragonballs/earth2(locate(src.x,src.y,src.z))
								if(src.gotdb3==1)
									src.gotdb3=0
									new /obj/dragonballs/earth3(locate(src.x,src.y,src.z))
								if(src.gotdb4==1)
									src.gotdb4=0
									new /obj/dragonballs/earth4(locate(src.x,src.y,src.z))
								if(src.gotdb5==1)
									src.gotdb5=0
									new /obj/dragonballs/earth5(locate(src.x,src.y,src.z))
								if(src.gotdb6==1)
									src.gotdb6=0
									new /obj/dragonballs/earth6(locate(src.x,src.y,src.z))
								if(src.gotdb7==1)
									src.gotdb7=0
									new /obj/dragonballs/earth7(locate(src.x,src.y,src.z))
								src.loc=locate(75,75,10)
							if(src.dead == 0)
								if(src.name == usr.name)
									view(8) << "<font color = red><i>[src] dies right infront of you!"
									world << "<font color = red><b>Info: [src] has killed himself."
									if(usr.gotdb1==1)
										usr.gotdb1=0
										new /obj/dragonballs/earth1(locate(src.x,src.y,src.z))
									if(usr.gotdb2==1)
										usr.gotdb2=0
										new /obj/dragonballs/earth2(locate(src.x,src.y,src.z))
									if(usr.gotdb3==1)
										usr.gotdb3=0
										new /obj/dragonballs/earth3(locate(src.x,src.y,src.z))
									if(usr.gotdb4==1)
										usr.gotdb4=0
										new /obj/dragonballs/earth4(locate(src.x,src.y,src.z))
									if(usr.gotdb5==1)
										usr.gotdb5=0
										new /obj/dragonballs/earth5(locate(src.x,src.y,src.z))
									if(usr.gotdb6==1)
										usr.gotdb6=0
										new /obj/dragonballs/earth6(locate(src.x,src.y,src.z))
									if(usr.gotdb7==1)
										usr.gotdb7=0
										new /obj/dragonballs/earth7(locate(src.x,src.y,src.z))
									usr.verbs-= /mob/dbz/verb/Summon_Shenlong
								else
									view(8) << "<font color = red><i>[src] dies right infront of you!"
									world << "<font color = red><b>Info: [src] has been killed by [usr]."
								for(var/obj/dragonballs/O in src.contents)
									O.loc = locate(src.x,src.y,src.z)
								src.loc=locate(75,75,10)
								src.powerlevel = src.maxpowerlevel
								src.icon_state = ""
								src.spar = 0
								src.safe = 1
								src.dead = 1
								src.overlays += 'halo.dmi'
								src.grav = 0
								src.density = 1
								src.ko = 0
								for(var/mob/M in oview(8))
									if(usr.befriend == M.name)
										if(M.angered == 1)
											usr.powerlevel += 0
										if(M.angered == 0)
											view(10) << "<b><font color = blue>[M.name]: THATS ENOUGH!!!!!!!!!!!!"
											view(10) << "<i><b><font color = red>[M.name] explodes in anger as he sees his best friend die!"
											M.underlays += /obj/whiteaura
											M.powerlevel = (M.powerlevel * 4)
											M.knowledge += 2
											M.ragename = src.name
											M.angered= 1
											M.SSJ()
											M << "<font color = red><font size = 5>Hate <font color = blue>fills your soul as you see your best friend, [src.name], die infront of you."
											sleep(600)
											M.underlays -= /obj/whiteaura
											M.angered = 0
											if(M.powerlevel <= M.maxpowerlevel)
												M.powerlevel += 0
											if(M.powerlevel > M.maxpowerlevel)
												M.powerlevel = M.maxpowerlevel
									else
										if(usr.angered == 1)
											usr.powerlevel += 0
										if(usr.angered == 0)
											view(8) << "<b><font color = blue>[M.name]: AAAAHHHHHH!!!!!!!!!!"
											view(8) << "<i><b><font color = red>[M.name] explodes in anger as a huge aura surrounds him!"
											M.underlays += /obj/whiteaura
											M.powerlevel = (M.powerlevel * 2)
											M.angered = 1
											M.ragename = src.name
											M.knowledge += 1
											M.SSJ()
											M << "<font color = blue>Hate fills your soul as you see [src.alignment] [src.name] die infront of you."
											sleep(100)
											M.underlays -= /obj/whiteaura
											M.angered = 0
											if(M.powerlevel <= M.maxpowerlevel)
												M.powerlevel += 0
											if(M.powerlevel > M.maxpowerlevel)
												M.powerlevel = M.maxpowerlevel
							else
								usr.powerlevel += 0




		KO()

			if(src.powerlevel <= 0)
				view(8) << "<b>[src] is knocked out!!</b>"
				src.ko = 1
				src.move = 0
				src.grav = 0
				sleep(100)
				src.ko = 0
				src.move = 1
				src.powerlevel = 5
				src.random = rand(1,3)
				if(src.random == 3)
					src.maxpowerlevel += rand(1,2)
				if(src.random == 2)
					src.maxpowerlevel += rand(0,1)
				if(src.random == 1)
					src.powerlevel += 0
			else
				src.powerlevel += 0

		FormTwo()
			if(usr.gonessj == null||usr.gonessj == 0)
				if(usr.race == "Icer")
					if(usr.powerlevel >= 100000)
						usr << "<b>You begin to feel your body straining...."
						sleep(rand(1,100))
						usr << "<b>You begin to transform!"
						flick("form2",usr)
						usr << "<b>Your clothes cannot fit your body anymore."
						usr.icon = 'ChangeForm2.dmi'
						usr.gonessj = 1
						usr.state = "Form Two"
						usr.contents += new /obj/Icer_Transform



		SNJ()
			if(usr.gonessj == 1)
				usr.powerlevel += 0
			if(usr.gonessj == 0||usr.gonessj == null)
				if(usr.race == "Namek-sei-jin"||usr.race == "Namek-jin")
					if(usr.powerlevel >= 75000)
						if(usr.knowledge >= 35)
							usr.random = rand(1,4)
							usr << "You sense a hidden power about to be released from you..."
							if(usr.random == 1||usr.random == 3)
								flick("trans",usr)
								usr.icon = 'super-namek.dmi'
								usr.maxpowerlevel = (usr.maxpowerlevel * 2)
								usr.knowledge += 10
								usr.gonessj = 1
								usr << "<b>Your skin turns dark and your eyes turn red. You sense your power increase greatly."
							if(usr.random == 2||usr.random == 4||usr.random == 5)
								usr << "<b>You couldn't unleash your hidden power."
								usr.gonessj = 1
								sleep(100)
								usr.gonessj = 0
						else
							usr.powerlevel += 0
					else
						usr.powerlevel += 0
				else
					usr.powerlevel += 0
			else
				usr.powerlevel += 0



		SSJ()
			if(usr.kaioken == 1)
				usr << "<b>You begin to get angered, but Kaioken strains your body."
			if(usr.kaioken == 0)
				if(usr.gonessj == 1)
					usr.powerlevel += 0
				if(usr.gonessj == 0)
					if(usr.race == "Saiya-jin"||usr.race == "Halfbreed")
						if(usr.maxpowerlevel >= 800000&&usr.knowledge >= 20)
							usr.gonessj = 1
							usr.race = "Saiya-jin"
							usr << "<b>Tears start to fill your eyes...."
							oview(8) << "<b>Tears start to fill [usr]'s eyes...."
							usr.icon_state = "ssj"
							sleep(30)
							usr.random = rand(1,2)
							if(usr.random == 1)
								usr << "<b>You calm down, and return to normal."
								usr.icon_state = ""
								usr.gonessj = 0
							if(usr.random == 2)
								usr << "<b>Your hair starts to stand on end..."
								oview(8) << "<b>[usr]'s hair begins to stand on end..."
								sleep(30)
								usr.random = rand(1,2)
								if(usr.random == 1)
									usr << "<b>You calm down, and return to normal."
									usr.icon_state = ""
									usr.gonessj = 0
								if(usr.random == 2)
									usr.random = rand(1,10)
									if(usr.random == 10)
										view(30) << "<b>[usr]: <font size = 5>AAAAAAHHHHHHHHHHHHHHHH!!!!!!!!!!!!"
										view(150) << "The ground begins to shake!!!</b>"
										sleep(20)
										flick("gonessj",usr)

										usr.maxpowerlevel += 100000
										usr.maxpowerlevel = round(usr.maxpowerlevel)
										usr.icon_state = ""
										usr.overlays = 0
										usr.overlays += 'hair_super_saiyajin.dmi'
										usr.overlays += /obj/tail
										usr.underlays += 'ssjaura.dmi'
										usr.opl = usr.powerlevel
										usr.powerlevel = usr.powerlevel * (rand(2,3))
										sleep(50)
										usr.overlays += 'elec.dmi'
										sleep(50)
										usr.powerlevel = usr.opl
										usr.random = rand(1,2)
										if(usr.random == 1)
											usr << "<b>You do not yet know the extent of Super Saiya-jin."
											usr.maxpowerlevel -= 100000
											usr << "<b>You get control of your body again."
											usr.underlays -= 'ssjaura.dmi'
											usr.underlays -= 'elec.dmi'
											usr.overlays -= 'hair_super_saiyajin.dmi'
											usr.gonessj = 0
											var/hairover
											hairover:icon = 'hair_black_spikey.dmi'
											hairover:icon += rgb(rhair,ghair,bhair)
											usr.overlays += hairover
										if(usr.random == 2)
											usr.gonessj = 1
											usr << "<b>You understand the extent of Super Saiya-jin!!</b>"
											usr << "<b>You get control of your body again."
											usr.underlays -= 'ssjaura.dmi'
											usr.overlays -= 'hair_super_saiyajin.dmi'
											usr.contents += new /obj/SSJ
											usr.ssj = 0
											var/hairover
											hairover:icon = 'hair_black_spikey.dmi'
											hairover += rgb(rhair,ghair,bhair)
											usr.overlays += hairover

									else

										view(30) << "<b>[usr]: <font size = 5>AAAAAAHHHHHHHHHHHHHHHH!!!!!!!!!!!!"
										view(150) << "The ground begins to shake!!!</b>"
										sleep(20)
										flick("gonessj",usr)
										usr.icon_state = ""
										usr.overlays = 0
										usr.overlays += 'hair_super_saiyajin.dmi'
										usr.underlays += 'ssjaura.dmi'
										usr.opl = usr.powerlevel
										usr.powerlevel = usr.powerlevel * (rand(2,3))
										sleep(50)
										usr.powerlevel = usr.opl
										usr.random = rand(1,2)
										if(usr.random == 1)
											usr << "<b>You do not yet know the extent of Super Saiya-jin."

											usr << "<b>You get control of your body again."
											usr.underlays -= 'ssjaura.dmi'
											usr.overlays += 'hair_black_spikey.dmi'
											usr.overlays -= 'hair_super_saiyajin.dmi'
											usr.gonessj = 0
											var/hairover
											hairover:icon = 'hair_black_spikey.dmi'
											hairover += rgb(rhair,ghair,bhair)
											usr.overlays += hairover
										if(usr.random == 2)
											usr.gonessj = 1
											usr << "<b>You understand the extent of Super Saiya-jin!!</b>"
											usr << "<b>You get control of your body again."
											usr.underlays -= 'ssjaura.dmi'
											usr.overlays += 'hair_black_spikey.dmi'
											usr.contents += new /obj/SSJ
											usr.ssj = 0
											usr.overlays -= 'hair_super_saiyajin.dmi'

											var/hairover
											hairover:icon = 'hair_black_spikey.dmi'
											hairover += rgb(rhair,ghair,bhair)
											usr.overlays += hairover






mob/monsters
	New()
		..()
		spawn(rand(3000))
			LifeCycle()
		return

	LifeCycle()
		if (client || isDead())
			return

		var/action_taken

		for (var/mob/other_mob in oview(1, src))
			if (istype(other_mob, /mob/monsters) || other_mob.isDead())
				continue

			Attack(other_mob)
			action_taken = 1

		for (var/mob/other_mob in oview(5, src))
			if (istype(other_mob, /mob/monsters) || other_mob.isDead())
				continue
				step_towards(src, other_mob)
				action_taken = 1


		if (action_taken)
			spawn(lifecycle_delay)
				LifeCycle()
			return
		..()
obj/var
	lastx
	lasty
	lastz
obj
	faceicondisplay
		icon='random.dmi'
	auracolorer
		verb
			Aura_Color()
				set category="Skills"
				usr.underlays -= /obj/whiteaura
				usr.aura = 1
				var/cred = input("How much red do you want in your aura? (0,0,0 = Black Aura, 255,255,255 = White Aura)") as num
				var/cgreen = input("How much green do you want in your aura? (0,0,0 = Black Aura, 255,255,255 = White Aura)") as num
				var/cblue = input("How much blue do you want in your aura? (0,0,0 = Black Aura, 255,255,255 = White Aura)") as num
				usr.customred = cred
				usr.customgreen = cgreen
				usr.customblue = cblue

obj
	Namek_Trans
		verb
			Namektrans()
				set category="Skills"
				set name ="Transform"
				switch(input("Which form do you wish to Transform/Revert?","Transform",text) in list("Fused","Revert","None"))
					if("Fused")
						if(usr.state == "Normal")
							if(usr.maxpowerlevel >= 1000000)
								view(8) << "<font color = green>-[usr.name]<font color = white> begins to transform!"
								flick("trans",usr)
							//	usr.oicon=usr.icon
								usr.icon = 'super-namek.dmi'
								usr.powerlevel = usr.maxpowerlevel * 3
								usr.overlays += 'elec.dmi'
								usr.state = "Fused With Nail"
							else
								usr << "<i>You still are too weak...."
						else
							usr << "<b>You are transformed already!."

					if("Revert")
						if(usr.state == "Normal")
							usr << "You are reverted already."
						else
							view(8) << "<font color = green>-[usr.name]<font color = white> begins to revert from [usr.state]-"
							usr.icon = usr.oicon
							usr.overlays -= 'elec.dmi'
							usr.state = "Normal"
							if(usr.powerlevel >= usr.maxpowerlevel)
								usr.powerlevel = usr.maxpowerlevel

obj
	Buu_Trans
		verb
			Buutrans()
				set category="Skills"
				set name ="Buu Transform"
				switch(input("Which form do you wish to Transform/Revert?","Buu Transform",text) in list("Evil Buu","Super Buu","None"))
					if("Evil Buu")
						if(usr.state == "Normal")
							if(usr.maxpowerlevel >= 1000000)
								view(8) << "<font color = green>-[usr.name]<font color = white> begins to transform to Evil Buu!"
								flick("trans",usr)
							//	usr.oicon=usr.icon
								usr.icon = 'evilbuu.dmi'
								usr.maxpowerlevel = usr.maxpowerlevel * 1.5
								usr.state = "Evil Buu"
							else
								usr << "<i>You still are too weak...."
						else
							usr << "<b>You are transformed already!."

					if("Super Buu")
						if(usr.state == "Evil Buu")
							if(usr.maxpowerlevel >= 5000000)
								view(8) << "<font color = green>-[usr.name]<font color = white> begins to transform to Super Buu!"
								flick("trans",usr)
							//	usr.oicon=usr.icon
								usr.icon = 'buu2.dmi'
								usr.maxpowerlevel = usr.maxpowerlevel * 2
								usr.overlays += 'elec.dmi'
								usr.state = "Super Buu"
							else
								usr << "<i>You still are too weak...."
						else
							usr << "<b>You are transformed already!"

obj
	Demon_Trans
		verb
			Demontrans()
				set category="Skills"
				set name ="Transform"
				switch(input("Which form do you wish to Transform/Revert?","Transform",text) in list("Stage 2","Stage 3","Stage 4","Revert","None"))
					if("Stage 2")
						if(usr.state == "Normal")
							if(usr.maxpowerlevel >= 1000000)
								view(8) << "<font color = green>-[usr.name]<font color = white> begins to transform!"
								flick("trans",usr)
							//	usr.oicon=usr.icon
								usr.icon = 'janemba.dmi'
								usr.powerlevel = usr.maxpowerlevel * 3
								usr.overlays += 'elec.dmi'
								usr.state = "demonized"
							else
								usr << "<i>You still are too weak...."
						else
							usr << "<b>You are transformed already!"

					if("Stage 3")
						if(usr.state == "demonized")
							if(usr.maxpowerlevel >= 10000000)
								view(8) << "<font color = green>-[usr.name]<font color = white> begins to transform to Ultra!"
								flick("trans",usr)
								usr.icon = 'Demonform2.dmi'
								usr.powerlevel = usr.maxpowerlevel * 4
								usr.overlays -= 'elec.dmi'
								usr.overlays += 'redlighting.dmi'
								usr.state = "Stage 3"
							else
								usr << "<i>You still are too weak...."
						else
							usr << "<b>You need to be in stage 2!"

					if("Stage 4")
						if(usr.state == "Stage 3")
							if(usr.maxpowerlevel>= 1000000000)
								view(8) << "<font color = green>-[usr.name]<font color = red> begins to unleash their inner darkness!"
								flick("Trans",usr)
								usr.icon =  'Demonform3.dmi'
								usr.powerlevel = usr.maxpowerlevel * 6
								usr.overlays -= 'redlighting.dmi'
								sleep(10)
								usr.overlays += 'whitelighting.dmi'
								usr.state ="Stage 4"
							else
								usr << "<i>You still are too weak...."
						else
							usr << "<b>You need to be in stage 3!"

					if("Revert")
						if(usr.state == "Normal")
							usr << "You are reverted already."
						else
							view(8) << "<font color = green>-[usr.name]<font color = white> begins to revert!"
							usr.icon=usr.oicon
							usr.overlays -= 'greenlightning.dmi'
							usr.overlays -= 'whitelighting.dmi'
							usr.overlays -= 'elec.dmi'
							usr.state = "Normal"
							if(usr.powerlevel >= usr.maxpowerlevel)
								usr.powerlevel = usr.maxpowerlevel

obj
	Human_Transform
		verb
			HumanTransform()
				set category="Skills"
				set name ="Transform"
				switch(input("Which form do you wish to Transform/Revert?","Transform",text) in list("Earth Warrior","Revert","None"))
					if("Earth Warrior")
						if(usr.state == "Normal")
							if(usr.maxpowerlevel >= 800000&&usr.knowledge >= 15)
								view(8) << "<font color = green>-[usr.name]<font color = white> begins to transform!"
								flick("trans",usr)
							//	usr.oicon=usr.icon
								usr.icon = 'ssj3male.dmi'
								usr.powerlevel = usr.maxpowerlevel * 3
								usr.state = "Earth Warrior"
								usr.overlays += 'elec.dmi'
							else
								usr << "<i>You still are too weak...."
						else
							usr << "<b>You are transformed already!."

					if("Revert")
						if(usr.state == "Normal")
							usr << "You are reverted already."
						else
							view(8) << "<font color = green>-[usr.name]<font color = white> begins to revert from [usr.state]-"
							usr.icon = usr.oicon
							usr.overlays -= 'elec.dmi'
							usr.state = "Normal"
							if(usr.powerlevel >= usr.maxpowerlevel)
								usr.powerlevel = usr.maxpowerlevel

obj
	Angelic_Transform
		verb
			AngelTransform()
				set category="Skills"
				set name ="Transform"
				switch(input("Which form do you wish to Transform/Revert?","Transform",text) in list("Angel","Revert","None"))
					if("Angel")
						if(usr.state == "Normal")
							if(usr.maxpowerlevel >= 300000&&usr.knowledge >= 5)
								view(8) << "<font color = green>-[usr.name]<font color = white> begins to transform!"
								flick("Trans",usr)
							//	usr.oicon=usr.icon
								usr.icon = 'male-angle.dmi'
								usr.powerlevel = usr.maxpowerlevel * 3
								usr.state = ""
								usr.overlays += 'elec.dmi'
								usr.overlays -= 'hair_vegeta.dmi'
								usr.overlays -= 'hair_goku.dmi'
								usr.overlays -= 'hair_black_long.dmi'
								usr.overlays -= 'hair_black_short.dmi'
								usr.overlays -= 'hair_black_spikey.dmi'
								usr.overlays -= 'hair_Gohan.dmi'
							else
								usr << "<i>You still are too weak...."
						else
							usr << "<b>You are transformed already!."

					if("Revert")
						if(usr.state == "Normal")
							usr << "You are reverted already."
						else
							view(8) << "<font color = green>-[usr.name]<font color = white> begins to revert from [usr.state]-"
							usr.icon = usr.oicon
							usr.overlays -= 'elec.dmi'
							usr.state = "Normal"
							if(usr.powerlevel >= usr.maxpowerlevel)
								usr.powerlevel = usr.maxpowerlevel


obj
	Android_Transform
		verb
			AndroidTransform()
				set category="Skills"
				set name ="Transform"
				switch(input("Which form do you wish to Transform/Revert?","Transform",text) in list("Super","Revert","None"))
					if("Super")
						if(usr.state == "Normal")
							if(usr.maxpowerlevel >= 300000 && usr.chips>=10)
								view(8) << "<font color = green>-[usr.name]<font color = white> begins to transform!"
							//	usr.oicon=usr.icon
								usr.icon = 'USupersayajin.dmi'
								var/red = input("How much red (out of the RGB) do you want to put in your skin?| (0,0,0) = Black | (255,255,255) = White. |") as num|null
								usr.icon += rgb((red),0,0)
								var/blue = input("How much green (out of the RGB) do you want to put in your skin?| (0,0,0) = Black | (255,255,255) = White. |") as num|null
								usr.icon += rgb(0,(blue),0)
								var/green = input("How much blue (out of the RGB) do you want to put in your skin?| (0,0,0) = Black | (255,255,255) = White. |") as num|null
								usr.icon += rgb(0,0,(green))
								usr.powerlevel = usr.maxpowerlevel * 3
								usr.state = "Super Android"
							else
								usr << "<i>You still are too weak...."
						else
							usr << "<b>You are transformed already!."


					if("Revert")
						if(usr.state == "Normal")
							usr << "You are reverted already."
						else
							view(8) << "<font color = green>-[usr.name]<font color = white> begins to revert from [usr.state]-"
							usr.icon = usr.oicon
							usr.overlays -= 'elec.dmi'
							usr.state = "Normal"
							if(usr.powerlevel >= usr.maxpowerlevel)
								usr.powerlevel = usr.maxpowerlevel


	Icer_Transform
		verb
			Transform()
				set category = "Skills"
				set name = "Transform"
				switch(input("Which form do you wish to Transform/Revert?","Transform",text) in list("Form Two","Form Three","Form Four","Revert","None"))
					if("Form Two")
						if(usr.state == "Normal")
							if(usr.maxpowerlevel >= 100000)
								view(8) << "<font color = green>-[usr.name]<font color = white> begins to transform!-"
								flick("form2",usr)
								usr.icon = 'ChangeForm2.dmi'
								usr.powerlevel = usr.maxpowerlevel * 1.5
								usr.state = "Form Two"
							else
								usr << "<i>You still are too weak...."
						else
							usr << "<b>You must be in Form One."

					if("Form Three")
						if(usr.state == "Form Two")
							if(usr.maxpowerlevel >= 500000)
								view(8) << "<font color = green>-[usr.name]<font color = white> begins to transform!-"
								flick("form3",usr)
								usr.icon = 'ChangeForm3.dmi'
								usr.powerlevel = usr.maxpowerlevel * 3
								usr.state = "Form Three"
							else
								usr << "<i>You still are too weak...."

						else
							usr << "<b>You must be in Form Two."

					if("Form Four")
						if(usr.state == "Form Three")
							if(usr.maxpowerlevel >= 1000000)
								view(8) << "<font color = green>-[usr.name]<font color = white> begins to transform!-"
								flick("form4",usr)
								usr.icon = 'ChangeForm4.dmi'
								usr.powerlevel = usr.maxpowerlevel * 4
								usr.state = "Form Four"
							else
								usr << "<i>You still are too weak...."
						else
							usr << "<b>You must be in Form Three."
					if("Revert")
						if(usr.state == "Normal")
							usr << "You are reverted already."
						else
							view(8) << "<font color = green>-[usr.name]<font color = white> begins to revert from [usr.state]-"
							flick("revert",usr)
							usr.icon = 'changling.dmi'
							usr.state = "Normal"
							if(usr.powerlevel >= usr.maxpowerlevel)
								usr.powerlevel = usr.maxpowerlevel
obj
	Cell_Transform
		verb
			Transform()
				set category = "Skills"
				set name = "Transform"
				switch(input("Which form do you wish to Transform/Revert?","Transform",text) in list("Form Two","Form Three","Revert","None"))
					if("Form Two")
						if(usr.state == "Normal")
							if(usr.maxpowerlevel >= 500000)
								view(8) << "<font color = green>-[usr.name]<font color = white> begins to transform!"
								usr.icon = 'Cell1.dmi'
								usr.powerlevel = usr.maxpowerlevel * 2.0
								usr.state = "Form Two"
							else
								usr << "<i>You still are too weak...."
						else
							usr << "<b>You must be in Form One."

					if("Form Three")
						if(usr.state == "Form Two")
							if(usr.maxpowerlevel >= 2500000)
								view(8) << "<font color = green>-[usr.name]<font color = white> begins to transform!"
								usr.icon = 'Cell2.dmi'
								usr.powerlevel = usr.maxpowerlevel * 3.5
								usr.state = "Form Three"
							else
								usr << "<i>You still are too weak...."

						else
							usr << "<b>You must be in Form Two."

					if("Revert")
						if(usr.icon == "Cell.dmi")
							usr << "You are reverted already."
						else
							view(8) << "<font color = green>-[usr.name]<font color = white> begins to revert from [usr.state]-"
							flick("revert",usr)
							usr.icon = 'Cell.dmi'
							usr.state = "Normal"
							if(usr.powerlevel >= usr.maxpowerlevel)
								usr.powerlevel = usr.maxpowerlevel


obj
	enrage
		verb
			Enrage()
				set category = "Skills"
				if(usr.entime == 1)
					usr << "You are still too angry..."
				else
					if(usr.ssj == null||usr.ssj == 0 && usr.kaioken == 0||usr.kaioken == null)
						usr << "<font face = Arial><font size = 2><font color = silver>You begin to get enraged....remembering all the hateful things in your past......"
						usr.powerlevel += 1
						usr.entime = 1
						usr.dir=2
						usr.icon_state = "ssj"
						usr.powerlevel += (rand(1,(usr.maxpowerlevel)))
						usr.FormTwo()
						usr.SSJ()
						usr.SNJ()
						sleep(40)
						usr.icon_state = ""
						sleep(rand(1,1200))
						usr.entime = 0
						usr << "You begin to calm..."
						usr.powerlevel=usr.maxpowerlevel
					else
						usr << "You are strained (using Super Saiyan or Kaioken?)."
obj
	SayajinTail
		verb
			Wrap_Tail()
				set category="Inventory"
				usr <<"You wrap your tail"
				usr.overlays -='tail.dmi'
				usr.overlays -='tail.dmi'
				usr.overlays -='tail.dmi'
				usr.overlays -= /obj/tail
			Unwrap_Tail()
				set category="Inventory"
				usr <<"You unwrap your tail"
				usr.overlays+='tail.dmi'

obj
	FatWrap
		verb
			FatWrap(mob/M in oview(8))
				set name = "FatWrap"
				set category = "Battle"
				if(usr.ased == 1)
					usr << "<b>You have wrapped recently!!</b>"
				if(usr.ased == 0)
					if(usr.spar == 1)
						usr << "<b>You cant while sparring."
					if(usr.spar == 0)
						if(usr.flight == 1)
							usr << "<b>You are too busy to! (You are flying)."
						if(usr.flight == 0)
							M.kiloc = M.loc
							s_missile('assimilate.dmi',usr,M)
							view(8) << "[usr.name] launches an Wrap attack at [M.name]!"
							sleep(5)
							if(M.loc == M.kiloc)
								usr.ased = 1
								view(8) << "<font color = blue><i>[M] gets held by [usr]'s Wrap!!"
								sleep(5)
								M.move = 0
								M.overlays += /obj/assim
								sleep(100)
								usr.ased = 0
								M.overlays -= /obj/assim
								M.move = 1


obj
	Tayioken
		verb
			Tayioken()
				set name="Solar Flare"
				set category = "Battle"
				if(usr.tayio == 1)
					usr << "You need to wait..."
				if(usr.tayio == null||usr.tayio == 0)
					view(8) << "<b><font color = red>Solar Flare!!!"
					usr.tayio = 1
					for(var/mob/M in oview(8))
						M << "<font color = green>You are blinded by [usr]'s Solar flare!"
						M:sight = 1
					sleep(rand(1,100))
					for(var/mob/M in world)
						M:sight = 0
					usr.tayio = 0



obj
	Absorb
		verb
			Absorb()
				set category = "Battle"
				for(var/mob/M in oview(1))
					if(usr.absorb == 1)
						usr << "You need to wait..."
					if(usr.absorb == null||usr.absorb == 0 && M.npc==0)
						if(usr.state == "Form Three")
							usr <<"You cant absorb in that stage"
						if(M.gm == 1)
							usr << "You cannot absorb Gms."
						else
							view(8) << "<font color = green>[usr.name] is stealing energy"
							usr.absorb = 1
							M << "<font color = green>[usr.name] is stealing your powerlevel!!!"
							absorba=usr.maxpowerlevel/rand(50,100)
							M.powerlevel-=absorba
							usr.powerlevel+=absorba
							usr.contents += new /obj/Cell_Transform
							sleep(rand(50,200))
							usr.absorb = 0

obj
	Buu_absorb
		verb
			absorb()
				set category = "Battle"
				for(var/mob/M in oview(1))
					if(usr.absorb == 1)
						usr << "You need to wait..."
					if(usr.absorb == null||usr.absorb == 0 && M.npc==2 && M.gm==1)
						usr <<"You cant absorb in that it looks bad to eat"
					else
						view(8) << "<font color = green>[usr.name] is absorbing energy"
						sleep(2)
						usr.absorb = 1
						M << "<font color = green>[usr.name] is absorbing your powerlevel!!!"
						absorba=usr.powerlevel*1.3
						M.powerlevel-=absorba
						usr.powerlevel+=absorba
						sleep(rand(50,600))
						usr.absorb = 0

obj
	fusion
		name = "Portarra Earrings"
		icon = 'poratta.dmi'
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'poratta.dmi'
					usr << "You remove the [src.name]."
					usr.portarra = 0
				else
					src.worn = 1
					usr.overlays += 'poratta.dmi'
					usr << "You wear the [src.name]."
					usr.portarra = 1
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
			Fuse(mob/M in oview(1))
				set category = "Skills"
				if(usr.hasfused==1||M.hasfused==1)
				else
					if(M.portarra == 1)
						if(usr.hasfused == 1)
							usr.powerlevel += 0
						else
							var/lead = copytext(usr.name,1,5)
							var/load = copytext(M.name,6)
							var/lead2 = copytext(M.name,1,5)
							var/load2 = copytext(usr.name,6)
							usr.random = 1
							M.random=2
							if(usr.random == 1)
								var/hairover = 'hairstrip.dmi'
								hairover += rgb(M.rhair,M.ghair,M.bhair)
								usr.overlays += hairover
							if(M.random == 2)
								var/hairovertwo = 'hairstrip2.dmi'
								hairovertwo += rgb(usr.rhair,usr.ghair,usr.bhair)
								M.overlays += hairovertwo

							view(8) << "[M] and [usr] fuse to make [lead][load]!!!"
							view(8) << "<font face = arial><tt>---===FUSION HA!!!===---"
						//	M.icon = usr.icon
							M.density = 1
						//	M.overlays = usr.overlays
							M.move = 1
						//	M.plarper = 1
							M.name = "[lead2][load2]"
							usr.name = "[lead][load]"
						//	usr.overlays += M.overlays


						//	M.overlays = usr.overlays
							M.contents += new /obj/GotenkArmor
							usr.contents += new /obj/GogetaArmor
							M.overlays+='GotenkVest.dmi'
							usr.overlays+='GogetaVest.dmi'
							M.loc=locate(usr.x,usr.y,usr.z)
							M.follow = usr.name
							//M.fusionfollow()
							usr.maxpowerlevel += M.maxpowerlevel
							M.maxpowerlevel=usr.maxpowerlevel

							usr.hasfused=1
							M.hasfused=1



mob
	proc
		fusionfollow()
			for(var/mob/M in world)
				if(src.follow == usr.name)
					src.loc = usr.loc
					sleep(1)
					src.fusionfollow()
				else
					..()


obj
	Mystic
		verb
			Transform()
				set category = "Skills"
				set name = "Transform"
				if(usr.ssj == 1)
					usr << "You are Mystic already."
				if(usr.ssj == 0 && usr.kaioken == 0)
					if(usr.powerlevel < 2500000)
						usr << "<b>You seem too weak to."
					if(usr.powerlevel >= 2500000&&usr.knowledge >= 35)
						usr << "<b>Your Aura Grows wildly."
						oview(8) << "<b>**<font color = white>[usr]'s hair begins to stand on end and sparks surround him.<font color = white>**"
						usr.underlays += 'myticaura.dmi'
						usr.overlays+='elec.dmi'
						usr.ssj = 1
						usr.ofaceicon = usr.faceicon
						usr.faceicon = 'gohan.bmp'
						usr.state = "Mystic"
						usr.powerlevel = (usr.powerlevel * (rand(3.5,4)))
						usr.powerlevel = round(usr.powerlevel)
		verb
			Revert()
				set category = "Skills"
				set name = "Revert"
				if(usr.ssj == 0)
					usr << "<b>You arent Mystic."
				if(usr.ssj == 1)
					usr << "<b>You begin to calm down...."
					usr.underlays -= 'myticaura.dmi'
					usr.underlays -= 'myticaura.dmi'
					usr.underlays -= 'myticaura.dmi'
					usr.overlays-='elec.dmi'
					usr.icon = usr.oicon
					usr.faceicon = usr.ofaceicon
					usr.state = "Normal"
					usr.ssj = 0
					usr.overlays-='hair_black_spikey.dmi'
					if (usr.hair=="Spikey")
						var/hairover = 'hair_black_spikey.dmi'
						hairover += rgb(rhair,ghair,bhair)
						usr.overlays += hairover
					if (usr.hair=="long")
						var/hairover = 'hair_black_long.dmi'
						hairover += rgb(rhair,ghair,bhair)
						usr.overlays += hairover
					if (usr.hair=="Short")
						var/hairover = 'hair_black_short.dmi'
						hairover += rgb(rhair,ghair,bhair)
						usr.overlays += hairover
					if (usr.hair=="Vegeta")
						var/hairover = 'hair_vegeta.dmi'
						hairover += rgb(rhair,ghair,bhair)
						usr.overlays += hairover
					if (usr.hair=="Gohan")
						var/hairover = 'hair_Gohan.dmi'
						hairover += rgb(rhair,ghair,bhair)
						usr.overlays += hairover
					if (usr.hair=="Goku")
						var/hairover = 'hair_goku.dmi'
						hairover += rgb(rhair,ghair,bhair)
						usr.overlays += hairover
					if(usr.powerlevel <= usr.maxpowerlevel)
						usr.powerlevel += 0
					if(usr.powerlevel > usr.maxpowerlevel)
						usr.powerlevel = usr.maxpowerlevel

obj
	SSJ
		verb
			Revert()
				set category = "Skills"
				set name = "Revert"
				if(usr.ssj == 0)
					usr << "<b>You arent Super Saiyan..."
				if(usr.ssj == 1)
					usr << "<b>You begin to calm down...."
					usr.underlays -= 'ssjaura.dmi'
					usr.underlays -= 'ssjaura.dmi'
					usr.underlays -= 'ssjaura.dmi'
					usr.icon = usr.oicon
					usr.overlays -= 'ssj4-hair.dmi'
					usr.overlays -= 'elec.dmi'
					usr.overlays-='ssj4.dmi'
					usr.overlays -= 'hair_super_saiyajin.dmi'
					usr.overlays -= 'ssj3.dmi'
					usr.overlays -= 'hair_black_spikey.dmi'
					usr.overlays -= 'hair_black_long.dmi'
					usr.overlays-= 'hair_vegeta_ssj.dmi'
					usr.overlays-= 'hair_vegeta_ssj.dmi'
					usr.overlays-= 'hair_vegeta_ssj.dmi'

					usr.overlays-= 'hair_ultrasuper_saiyajin.dmi'
					usr.overlays-= 'hair_ultrasuper_saiyajin.dmi'
					usr.overlays-= 'hair_ultrasuper_saiyajin.dmi'
					usr.overlays -= 'hair_black_short.dmi'
					usr.overlays -= 'hair_vegeta.dmi'
					usr.overlays-='hair_Gohan.dmi'
					usr.overlays -='hair_goku.dmi'
					usr.overlays -= 'hair_ssj_goku.dmi'
					usr.overlays -= 'hair_ssj3_goku.dmi'
					usr.overlays -= 'hair_ssj4_goku.dmi'
					usr.overlays -='Hair_Bald_Supersayajin.dmi'
					usr.faceicon = usr.ofaceicon
					usr.state = "Normal"
					usr.ssj = 0
					if (usr.hair=="Spikey")
						var/hairover = 'hair_black_spikey.dmi'
						hairover += rgb(rhair,ghair,bhair)
						usr.overlays += hairover
					if (usr.hair=="long")
						var/hairover = 'hair_black_long.dmi'
						hairover += rgb(rhair,ghair,bhair)
						usr.overlays += hairover
					if (usr.hair=="Short")
						var/hairover = 'hair_black_short.dmi'
						hairover += rgb(rhair,ghair,bhair)
						usr.overlays += hairover
					if (usr.hair=="Vegeta")
						var/hairover = 'hair_vegeta.dmi'
						hairover += rgb(rhair,ghair,bhair)
						usr.overlays += hairover
					if (usr.hair=="Goku")
						var/hairover = 'hair_goku.dmi'
						hairover += rgb(rhair,ghair,bhair)
						usr.overlays += hairover
					if (usr.hair=="Gohan")
						var/hairover = 'hair_Gohan.dmi'
						hairover += rgb(rhair,ghair,bhair)
						usr.overlays += hairover
					if(usr.powerlevel <= usr.maxpowerlevel)
						usr.powerlevel += 0
					if(usr.powerlevel > usr.maxpowerlevel)
						usr.powerlevel = usr.maxpowerlevel
			Transform()
				set category = "Skills"
				set name = "Transform"
				if(usr.kaioken==0)
					switch(input("What type of Super Saiyan do you wish to become?") in list("Super Saiyan","Ultra Super Saiyan","Super Saiyan 2","Super Saiyan 3","Super Saiyan 4","Cancel"))
						if("Ultra Super Saiyan")
							if(usr.ssj == 1)
								usr << "You are in SSJ already."
							else
								if(usr.powerlevel >= 2500000&&usr.knowledge >= 40)
									usr.overlays -= 'hair_black_spikey.dmi'
									usr.overlays -= 'hair_black_long.dmi'
									usr.overlays -= 'hair_black_short.dmi'
									usr.overlays -= 'hair_vegeta.dmi'
									usr.overlays-='hair_Gohan.dmi'
									usr.overlays -='hair_goku.dmi'
									usr << "<b>You explode in rage and you go Ultra Super Saiya-jin."
									oview(8) << "<b>**<font color = red>[usr]'s hair begins to stand on end as a golden aura surrounds him.<font color = white>**"
									oview(8) << "<b>**<font color = red>[usr]'s muscles bulge and his pupils disapear.<font color = white>**"
								//	usr.overlays += 'hair_super_saiyajin.dmi'
									if (usr.hair=="Spikey")
										usr.overlays += 'hair_ultrasuper_saiyajin.dmi'
									if (usr.hair=="long")
										var/hairover = 'hair_black_long.dmi'
										hairover += rgb(160,160,50)
										usr.overlays += hairover
										usr.overlays += 'hair_ultrasuper_saiyajin.dmi'
									if (usr.hair=="Short")
										usr.overlays += 'hair_ultrasuper_saiyajin.dmi'
									if (usr.hair=="Gohan")
										usr.overlays += 'hair_ultrasuper_saiyajin.dmi'
									if (usr.hair=="Vegeta")
										var/hairover = 'hair_vegeta.dmi'
										hairover += rgb(180,180,80)
										usr.overlays += hairover
									if (usr.hair=="Goku")
										usr.overlays += 'hair_ssj_goku.dmi'
									if (usr.hair=="Bald")
										usr.overlays +='Hair_Bald_Supersayajin.dmi'
									usr.overlays -= 'hair_black_spikey.dmi'
									usr.overlays -= 'hair_black_long.dmi'
									usr.overlays -= 'hair_black_short.dmi'
									usr.overlays -= 'hair_vegeta.dmi'
									usr.overlays -= 'hair_goku.dmi'
									usr.underlays += 'ssjaura.dmi'
									usr.icon='USupersayajin.dmi'
									usr.ssj = 1
									usr.ofaceicon = usr.faceicon
							//		usr.faceicon = 'ssjgoku.bmp'
									usr.state = "Ultra Super Saiya-jin"
									usr.powerlevel = (usr.powerlevel * (rand(2,3)))
									usr.powerlevel = round(usr.powerlevel)
									usr.tiredssj()
								else
									usr << "<b>You feel too weak to go Super Saiyan."
						if("Super Saiyan")
							if(usr.ssj == 1)
								usr << "You are in SSJ already."
							else

								if(usr.powerlevel >= 800000&&usr.knowledge >= 20)
									usr.overlays -= 'hair_black_spikey.dmi'
									usr.overlays -= 'hair_black_long.dmi'
									usr.overlays -= 'hair_black_short.dmi'
									usr.overlays -= 'hair_vegeta.dmi'
									usr.overlays-='hair_Gohan.dmi'
									usr.overlays -='hair_goku.dmi'
									usr << "<b>You explode in rage as you go Super Saiya-jin."
									oview(8) << "<b>**<font color = red>[usr]'s hair begins to stand on end as a golden aura surrounds him.<font color = white>**"
									if (usr.hair=="Spikey")
										usr.overlays += 'hair_super_saiyajin.dmi'
									if (usr.hair=="long")
										var/hairover = 'hair_black_long.dmi'
										hairover += rgb(160,160,50)
										usr.overlays += hairover
										usr.overlays += 'hair_super_saiyajin.dmi'
									if (usr.hair=="Short")
										usr.overlays += 'hair_super_saiyajin.dmi'
									if (usr.hair=="Gohan")
										usr.overlays += 'hair_super_saiyajin.dmi'
									if (usr.hair=="Vegeta")
										var/hairover = 'hair_vegeta.dmi'
										hairover += rgb(180,180,80)
										usr.overlays += hairover
									if (usr.hair=="Goku")
										usr.overlays += 'hair_ssj_goku.dmi'
									if (usr.hair=="Bald")
										usr.overlays +='Hair_Bald_Supersayajin.dmi'
									usr.overlays -= 'hair_black_spikey.dmi'
									usr.overlays -= 'hair_black_long.dmi'
									usr.overlays -= 'hair_black_short.dmi'
									usr.overlays -= 'hair_vegeta.dmi'
									usr.overlays -= 'hair_goku.dmi'
									usr.underlays += 'ssjaura.dmi'
									usr.ssj = 1
									usr.ofaceicon = usr.faceicon
									usr.state = "Super Saiya-jin"
									usr.powerlevel = (usr.powerlevel * (rand(2,2.5)))
									usr.powerlevel = round(usr.powerlevel)
									usr.tiredssj()
								else
									usr << "<b>You feel too weak to go Super Saiyan."
						if("Super Saiyan 2")
							if(usr.ssj==1)
								usr << "You are in SSJ already."
							else
								if(usr.powerlevel >= 5000000&&usr.knowledge >= 60)
									usr.overlays -= 'hair_black_spikey.dmi'
									usr.overlays -= 'hair_black_long.dmi'
									usr.overlays -= 'hair_black_short.dmi'
									usr.overlays -= 'hair_vegeta.dmi'
									usr.overlays -='hair_goku.dmi'
									usr.overlays-='hair_Gohan.dmi'
									usr << "<b>You explode in rage as you go Super Saiya-jin 2."
									oview(8) << "<b>**<font color = red>[usr]'s hair begins to stand on end and spike up as electricity flows around him and a golden aura surrounds him.<font color = white>**"
								//	usr.overlays += 'hair_super_saiyajin.dmi'
									if (usr.hair=="Spikey")
										usr.overlays += 'hair_super_saiyajin.dmi'
									if (usr.hair=="Gohan")
										usr.overlays += 'hair_super_saiyajin.dmi'
									if (usr.hair=="long")
										var/hairover = 'hair_black_long.dmi'
										hairover += rgb(160,160,50)
										usr.overlays += hairover
										usr.overlays += 'hair_super_saiyajin.dmi'
									if (usr.hair=="Short")
										usr.overlays += 'hair_super_saiyajin.dmi'
									if (usr.hair=="Vegeta")
										var/hairover = 'hair_vegeta.dmi'
										hairover += rgb(180,180,80)
										usr.overlays += hairover
									if (usr.hair=="Goku")
										usr.overlays += 'hair_ssj_goku.dmi'
										usr.overlays -= 'hair_black_spikey.dmi'
									usr.overlays -= 'hair_black_long.dmi'
									usr.overlays -= 'hair_black_short.dmi'
									usr.overlays -= 'hair_vegeta.dmi'
									usr.overlays -= 'hair_goku.dmi'
									usr.overlays += 'elec.dmi'
									usr.underlays += 'ssjaura.dmi'
									usr.ofaceicon = usr.faceicon
								//	usr.faceicon = 'ssj2gohan.bmp'
									usr.ssj = 1
									usr.state = "Super Saiya-jin 2"
									usr.powerlevel = (usr.powerlevel * (rand(2.5,3.5)))
									usr.powerlevel = round(usr.powerlevel)
									usr.tiredssj()
								else
									usr << "<b>You feel too weak to go Super Saiyan 2."
						if("Super Saiyan 3")
							if(usr.ssj == 1)
								usr << "You are in SSJ already."
							else
								if(usr.powerlevel >= 10000000&&usr.knowledge >= 80)
									usr.overlays -= 'hair_black_spikey.dmi'
									usr.overlays -= 'hair_black_long.dmi'
									usr.overlays -= 'hair_black_short.dmi'
									usr.overlays -= 'hair_vegeta.dmi'
									usr.overlays-='hair_Gohan.dmi'
									usr.overlays -='hair_goku.dmi'
									usr << "<b>You explode in rage as you begin to go Super Saiya-jin 3."
									oview(8) << "<b>**<font color = red>[usr]'s hair begins to spike backwards, as his eyebrows begin to dispatch.<font color = white>**"
									usr.overlays += 'ssj3.dmi'
									usr.overlays -= 'hair_black_spikey.dmi'
									usr.overlays -= 'hair_black_long.dmi'
									usr.overlays -= 'hair_black_short.dmi'
									usr.overlays -= 'hair_vegeta.dmi'
									usr.overlays -= 'hair_goku.dmi'
									usr.underlays += 'ssjaura.dmi'
									usr.state = "Super Saiya-jin 3"
									usr.ofaceicon = usr.faceicon
								//	usr.faceicon = 'ssj2gohan.bmp'
									usr.ssj = 1
									usr.powerlevel = (usr.powerlevel * (rand(4,4.5)))
									usr.powerlevel = round(usr.powerlevel)
									usr.tiredssj()
								else
									usr << "<b>You feel too weak to go Super Saiyan 3."
						if("Super Saiyan 4")
							if(usr.ssj == 1)
								usr << "You are in SSJ already."
							else
								if(usr.powerlevel >=100000000&&usr.knowledge >= 100)
									usr.overlays -= 'hair_black_spikey.dmi'
									usr.overlays -= 'hair_black_long.dmi'
									usr.overlays -= 'hair_black_short.dmi'
									usr.overlays -= 'hair_vegeta.dmi'
									usr.overlays-='hair_Gohan.dmi'
									usr.overlays -='hair_goku.dmi'
									usr << "<b>You explode in rage as you begin to go Super Saiya-jin 4."
									oview(8) << "<b>**<font color = red>[usr]'s hair begins to spike backwards, as he grows red hair on his chest.<font color = white>**"
									//	usr.oicon = usr.icon
									usr.overlays+='ssj4.dmi'
								//	usr.icon = 'ssj4.dmi'
									if (usr.hair=="Spikey")
										usr.overlays += 'ssj4-hair.dmi'
										var/hairover = 'hair_black_spikey.dmi'
										hairover += rgb(0,0,0)
										usr.overlays += hairover
									if (usr.hair=="Gohan")
										usr.overlays += 'ssj4-hair.dmi'
										var/hairover = 'hair_black_spikey.dmi'
										hairover += rgb(0,0,0)
										usr.overlays += hairover
									if (usr.hair=="long")
										usr.overlays += 'ssj4-hair.dmi'
										var/hairover = 'hair_black_long.dmi'
										hairover += rgb(0,0,0)
										usr.overlays += hairover
									if (usr.hair=="Short")
										usr.overlays += 'ssj4-hair.dmi'
										var/hairover = 'hair_black_short.dmi'
										hairover += rgb(0,0,0)
										usr.overlays += hairover
									if (usr.hair=="Vegeta")
										usr.overlays += 'ssj4-hair.dmi'
										var/hairover = 'hair_vegeta.dmi'
										hairover += rgb(0,0,0)
										usr.overlays += hairover
									if (usr.hair=="Goku")
										usr.overlays +='hair_ssj4_goku.dmi'
										usr.underlays += 'ssjaura.dmi'
										usr.state = "Super Saiya-jin 4"
									usr.ssj = 1
									usr.powerlevel = (usr.powerlevel * (rand(6,6.5)))
									usr.powerlevel = round(usr.powerlevel)
									usr.tiredssj()
								else
									usr << "<b>You feel too weak to go Super Saiyan 4."
				else
					usr << "You cannot go Super Saiyan while you are using Kaioken."

mob
	proc
		tiredssj()
			if(usr.ssj == 1)
				sleep(rand(10,200))
				usr.powerlevel -= (rand(100,200))
				if(usr.powerlevel <= 1000)
					usr << "<b>You begin to calm down...."
					usr.underlays -= 'ssjaura.dmi'
					usr.underlays -= 'ssjaura.dmi'
					usr.underlays -= 'ssjaura.dmi'
					usr.icon = usr.oicon
					usr.overlays -= 'ssj4-hair.dmi'
					usr.icon=usr.oicon
					usr.overlays -= 'elec.dmi'
					usr.overlays-='ssj4.dmi'
					usr.overlays -= 'hair_super_saiyajin.dmi'
					usr.overlays -= 'ssj3.dmi'
					usr.overlays-= 'hair_vegeta_ssj.dmi'
					usr.overlays-= 'hair_ultrasuper_saiyajin.dmi'
					usr.overlays -= 'hair_black_spikey.dmi'
					usr.overlays -= 'hair_black_long.dmi'
					usr.overlays -= 'hair_black_short.dmi'
					usr.overlays -= 'hair_vegeta.dmi'
					usr.overlays-='hair_Gohan.dmi'
					usr.overlays -='hair_goku.dmi'
					usr.overlays -= 'hair_ssj_goku.dmi'
					usr.overlays -= 'hair_ssj3_goku.dmi'
					usr.overlays -= 'hair_ssj4_goku.dmi'
					usr.overlays -='Hair_Bald_Supersayajin.dmi'
					usr.faceicon = usr.ofaceicon
					usr.state = "Normal"
					usr.ssj = 0
					if (usr.hair=="Spikey")
						var/hairover = 'hair_black_spikey.dmi'
						hairover += rgb(rhair,ghair,bhair)
						usr.overlays += hairover
					if (usr.hair=="long")
						var/hairover = 'hair_black_long.dmi'
						hairover += rgb(rhair,ghair,bhair)
						usr.overlays += hairover
					if (usr.hair=="Short")
						var/hairover = 'hair_black_short.dmi'
						hairover += rgb(rhair,ghair,bhair)
						usr.overlays += hairover
					if (usr.hair=="Vegeta")
						var/hairover = 'hair_vegeta.dmi'
						hairover += rgb(rhair,ghair,bhair)
						usr.overlays += hairover
					if (usr.hair=="Goku")
						var/hairover = 'hair_goku.dmi'
						hairover += rgb(rhair,ghair,bhair)
						usr.overlays += hairover
					if (usr.hair=="Gohan")
						var/hairover = 'hair_Gohan.dmi'
						hairover += rgb(rhair,ghair,bhair)
						usr.overlays += hairover
						if(usr.powerlevel <= usr.maxpowerlevel)
							usr.powerlevel += 0
					if(usr.powerlevel > usr.maxpowerlevel)
						usr.powerlevel = usr.maxpowerlevel
						usr.KO()
					if(usr.powerlevel >= 1000)
						usr.tiredssj()
mob
	proc
		kaiokenstrain()
			if(usr.kaioken == 1)
				sleep(rand(10,200))
				usr.powerlevel -= (rand(100,200))
				if(usr.powerlevel <= 1000)
					usr << "<b>You feel the strain of Kaioken."
					usr.powerlevel = 0
					usr.underlays -= 'kaioaura.dmi'
					usr.kaioken = 0
					usr.KO()
				if(usr.powerlevel >= 1000)
					usr.kaiokenstrain()



obj
	tail
		icon = 'tail.dmi'
		layer = MOB_LAYER + 5


obj
	flute
		icon = 'turfs.dmi'
		icon_state = "flute"
		name = "Tapion's Flute"
		verb
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				usr.tapion = 0
				Move(usr)
			Play()
				set category = "Inventory"
				if(usr.tapion == 1)
					usr << "<b>But you feel soothed already..."
				if(usr.tapion == 0)
					usr.icon_state = "play"
					usr.tapion = 1
					usr.underlays += /obj/whiteaura
					usr.move = 1
					for(var/mob/M in view(8))
						world << "<b><font color = silver><font size = 1>You feel a chill go down your spine as the calming melody of Tapion is played by [usr]."
						M.powerlevel *= 1.1
						M.powerlevel = round(M.powerlevel)
						sleep(100)
						world << "<b>The melody drives into your heart. It fills your body with good."
						sleep(1020)
						world << "<b>As the melody stops, you feel your body rejuivinate."
						M.powerlevel = M.maxpowerlevel
						M.icon_state = ""
						M.tapion = 0






obj
	senzu
		icon = 'turfs.dmi'
		icon_state = "senzu"
		name = "Senzu Bean"
		verb
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
			Eat()
				set category = "Inventory"
				usr.powerlevel = usr.maxpowerlevel
				usr << "<b>You feel better as you eat a Senzu Bean."
				del(src)
obj
	yemmafruit
		icon = 'turfs6.dmi'
		icon_state = "yemmafruit"
		name = "Yemma Fruit"
		verb
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
			Eat()
				set category = "Inventory"
				usr.powerlevel = usr.maxpowerlevel*2
				usr << "<b>You feel better as you eat the Yemma Fruit."
				del(src)
obj
	ray
		icon = 'ray.dmi'
		layer = MOB_LAYER + 99999999999999999999

obj
	wover
		icon = 'turfs.dmi'
		icon_state = "wover"
		density = 0
		layer = MOB_LAYER + 99999
turf
	fog
		icon = 'turfs.dmi'
		icon_state = "fog"
		density = 0
		layer = MOB_LAYER + 99999
	fog1
		icon = 'turfs.dmi'
		icon_state = "fog1"
		density = 0
		layer = MOB_LAYER + 99999
	fog2
		icon = 'turfs.dmi'
		icon_state = "fog2"
		density = 0
		layer = MOB_LAYER + 99999
	fog3
		icon = 'turfs.dmi'
		icon_state = "fog3"
		density = 0
		layer = MOB_LAYER + 99999
	fog4
		icon = 'turfs.dmi'
		icon_state = "fog4"
		density = 0
		layer = MOB_LAYER + 99999
obj
	transwater
		icon = 'turfs.dmi'
		icon_state = "transwater"
		density = 0
		layer = MOB_LAYER + 99999

obj
	ki
		icon = 'skills.dmi'
		icon_state = "ki"
		layer = MOB_LAYER + 99


obj
	WeightTraining100
		name="100 lbs Weight"
		icon = 'weight-objs.dmi'
		icon_state = "w100"
		lift = 0
		layer = MOB_LAYER + 99
		verb
			Lift()
				set category = "Training"
				set src in oview(0)
				if(src.lift == 0)
					if(usr.flight == 1)
						usr << "Not while flying."
					if(usr.flight == 0)
						usr.move = 0
						src.lift = 1
						src.icon_state = "wbar100"
						usr.icon_state = "weight-lifting"
						sleep(10)
						usr.random = rand(10,50)
						if(usr.random == 50)
							usr.exp += 40
						else
							usr.exp += 10
						sleep(10)
						usr.random = rand(10,50)
						if(usr.random == 50)
							usr.exp += 40
						else
							usr.exp += 10

							sleep(10)
							usr.random = rand(10,50)
							if(usr.random == 50)
								usr.exp += 20
							else
								usr.exp += 20
							src.lift = 0
							usr.move = 1
							usr.levelcheck()
							src.icon_state = "w100"
							usr.icon_state = ""
							usr.FlightLearn()
							usr.AuraTechLearn()
							usr.FocusLearn()
				else

					usr << "It's being lifted already."
obj
	WeightTraining1000
		name="1000 lbs Weight"
		icon = 'weight-objs.dmi'
		icon_state = "w1000"
		lift = 0
		layer = MOB_LAYER + 99
		verb
			Lift()
				set category = "Training"
				set src in oview(0)
				if(src.lift == 0)
					if(usr.flight == 1)
						usr << "Not while flying."
					if(usr.flight == 0)
						usr.move = 0
						src.lift = 1
						src.icon_state = "wbar1000"
						usr.icon_state = "weight-lifting"
						sleep(10)
						usr.random = rand(20,100)
						if(usr.random == 100)
							usr.exp += 80
						else
							usr.exp += 20
						sleep(10)
						usr.random = rand(20,100)
						if(usr.random == 100)
							usr.exp += 80
						else
							usr.exp += 20

							sleep(10)
							usr.random = rand(20,100)
							if(usr.random == 100)
								usr.exp += 100
							else
								usr.exp += 100
							src.lift = 0
							usr.move = 1
							usr.levelcheck()
							src.icon_state = "w1000"
							usr.icon_state = ""
							usr.FlightLearn()
							usr.AuraTechLearn()
							usr.FocusLearn()
				else
					usr << "It's being lifted already."
obj
	WeightTraining10000
		name="10000 lbs Weight"
		icon = 'weight-objs.dmi'
		icon_state = "w10000"
		lift = 0
		layer = MOB_LAYER + 99
		verb
			Lift()
				set category = "Training"
				set src in oview(0)
				if(src.lift == 0)
					if(usr.flight == 1)
						usr << "Not while flying."
					if(usr.flight == 0)
						usr.move = 0
						src.lift = 1
						src.icon_state = "wbar10000"
						usr.icon_state = "weight-lifting"
						sleep(10)
						usr.random = rand(200,1000)
						if(usr.random == 1000)
							usr.exp += 10
						else
							usr.exp += 60
						sleep(10)
						usr.random = rand(200,1000)
						if(usr.random == 1000)
							usr.exp += 60
						else
							usr.exp += 10

							sleep(10)
							usr.random = rand(200,1000)
							if(usr.random == 1000)
								usr.exp += 60
							else
								usr.exp += 10
							src.lift = 0
							usr.move = 1
							usr.levelcheck()
							src.icon_state = "w10000"
							usr.icon_state = ""
							usr.FlightLearn()
							usr.AuraTechLearn()
							usr.FocusLearn()
				else
					usr << "It's being lifted already."
obj
	MeditationPad
		icon = 'turfs.dmi'
		icon_state = "whitefloor"
		verb
			Meditate()
				if(usr.meditate == 0)
					usr.powerlevel += 0
				if(usr.meditate == 1)
					usr.overlays -= /obj/assim
					usr.random = rand(1,25)
					if(usr.random == 3)
						usr<<"<b><font size = 2>You increase your Power Level!"
						usr.maxpowerlevel += rand(5,25)
					if(usr.random==6)
						usr<<"<b><font size = 2>You gain some Experience!"
						usr.exp+=100
					if(usr.random ==9)
						usr << "<b><font size = 2>You gain more knowledge."
						usr.knowledge += 1
					if(usr.random == 12)
						usr << "<b><font size = 2>You gain more knowledge."
						usr.knowledge += 1
					if(usr.random == 15)
						usr << "<b><font size = 2>You gain more knowledge."
						usr.knowledge += 1
					if(usr.random == 18)
						usr<<"<b><font size = 2>You increase your Punch Strength!"
						usr.punchstrength += rand(5,10)
					if(usr.random == 21)
						usr<<"<b><font size = 2>You increase your Kick Strength!"
						usr.kickstrength += rand(5,10)
					if(usr.random == 24)
						usr<<"<b><font size = 2>You increase your Defense!"
						usr.defense += rand(5,10)
					usr.levelcheck()
					usr.FlightLearn()
					usr.AuraTechLearn()
					usr.FocusLearn()
					usr.AuraMake()
					sleep(40)
					usr.meditate()

obj
	SpeedBag
		icon = 'weight-objs.dmi'
		icon_state = "speed"
		density = 1
		verb
			Hit()
				set name = "SpeedBag"
				set category = "Training"
				set src in oview(1)
				if(usr.flight == 1)
					usr << "Not while flying."
					return
				if (usr.meditate==1)
					usr<<"Not while meditating"
					return
				if(usr.dir == 4)
					flick("speedhitright",src)
					flick("weight-training-right", usr)
					usr.move = 1
					usr.icon_state = ""
					usr.exp += (rand(1,30))
					usr.maxpowerlevel += (rand(50,300))
					usr.punchstrength += (rand(20,60))
					usr.kickstrength += (rand(10,30))
					usr.defense += (rand(10,30))
					usr.meditate = 0
					usr.levelcheck()
					usr.FlightLearn()
					usr.FocusLearn()
				if(usr.dir == 8)
					flick("speedhitleft",src)
					flick("weight-training-right", usr)
					usr.move = 1
					usr.icon_state = ""
					usr.exp += (rand(1,30))
					usr.maxpowerlevel += (rand(50,300))
					usr.punchstrength += (rand(20,60))
					usr.kickstrength += (rand(10,30))
					usr.defense += (rand(10,30))
					usr.meditate = 0
					usr.levelcheck()
					usr.FlightLearn()
					usr.FocusLearn()

obj
	PunchingBag
		icon = 'weight-objs.dmi'
		icon_state = "punchingbag"
		density = 1
		verb
			Hit()
				set name = "PunchingBag"
				set category = "Training"
				set src in oview(1)
				if(usr.flight == 1)
					usr << "Not while flying."
					return
				if (usr.meditate==1)
					usr<<"Not while meditating"
					return
				if(usr.dir == 4)
					flick("hpunchingbagright",src)
					flick("weight-training-right", usr)
					usr.move = 1
					usr.icon_state = ""
					usr.exp += (rand(1,70))
					usr.maxpowerlevel += (rand(100,600))
					usr.punchstrength += (rand(10,30))
					usr.kickstrength += (rand(20,60))
					usr.defense += (rand(10,30))
					usr.meditate = 0
					usr.levelcheck()
					usr.FlightLearn()
					usr.FocusLearn()
				if(usr.dir == 8)
					flick("hpunchingbagleft",src)
					flick("weight-training-right", usr)
					usr.move = 1
					usr.icon_state = ""
					usr.exp += (rand(1,70))
					usr.maxpowerlevel += (rand(100,600))
					usr.punchstrength += (rand(10,30))
					usr.kickstrength += (rand(20,60))
					usr.defense += (rand(10,30))
					usr.meditate = 0
					usr.levelcheck()
					usr.FlightLearn()
					usr.FocusLearn()

obj
	Machine
		icon = 'turfs.dmi'
		icon_state = "mach"
		density = 1
		verb
			Attack()
				set name = "Punch"
				set category = "Training"
				set src in oview(1)
				set desc = "Win Zenni!"
				if(usr.flight == 1)
					usr << "Not while flying."
				if(usr.resting==1)
					usr<<"Not while resting"
				else
					if(usr.dir == 8)
						if(usr.move == 0)
							usr << "Not now."
						if(usr.move == 1)
							view(8) << "<b>[usr] pulls his arm back..."
							usr.move = 0
							sleep(rand(1,60))
							flick("machhit",src)
							flick("weight-training-right", usr)
							if(usr.move == 0)
								usr.move = 1
								usr.icon_state = ""
								usr.exp += rand(1,4)
								var/damage = (usr.punchstrength / (rand(1,8)))
								damage = round(damage)
								damage += (rand(0,15))
								view(8) << "<font color = blue><i>[usr] hits the machine, doing about [damage] damage to it."
								usr.random = rand(1,3)
								if(usr.random == 2)
									if(damage >= 1000000)
										var/oloc
										flick("machdes",src)
										view(8) << "<font color = blue><i>[usr] hits the machine too hard, destroying it!!"
										oloc = src.loc
										src.loc=locate(10,150,150)
										var/err = new /obj/machwreck
										usr.zenni += (rand(1,1000))
										usr << "You got some Zenni from that last hit."
										sleep(600)

										del(err)
										src.loc=oloc

								if(usr.random == 1)
									usr.exp += rand(1,2)


								usr.meditate = 0
								usr.FlightLearn()
								usr.AuraTechLearn()
								view(8) << "<font color = blue><i>[usr] his the machine, doing [usr.powerlevel / (rand(2,8))] damage to the machine!"
								usr.exp += 0
								usr.move = 1
								usr.icon_state = ""
								usr.meditate = 0
						usr.levelcheck()

obj
	machwreck
		icon = 'turfs.dmi'
		icon_state = "machdead"

obj
	whiteaura
		icon = 'auras.dmi'
		icon_state = "whiteaura"

obj
	kaioaura
		icon = 'auras.dmi'
		icon_state = "kaioaura"

obj
	spar
		verb
			Punch(mob/M in oview(1))
				set src in oview(1)
				set category = "Training"
				if(usr.flight == 1)
					usr << "Not while flying!"
				if(usr.resting==1)
					usr<<"Not while resting"
				if(usr.flight == 0&&usr.resting==0)
					if(usr.spar == 0)
						usr << "You need to be sparring!"
					if(usr.spar == 1)
						if(usr.ko == 1)
							usr << "You are knocked out at the moment..."
						if(usr.ko == 0)
							if(usr.blocking == 1)
								usr << "Not while blocking!"
							if(usr.blocking == 0)
								if(M.spar == 0)
									usr << "He's not ready to spar."
								if(M.spar == 1)
									if(M.ko == 1)
										usr << "You can't hit a man when he's down..."
									if(M.ko == 0)
										if(M.blocking == 1)
											usr.random = rand(1,3)
											if(usr.random == 3)
												view(8) << "<font color = blue><i>[usr] breaks [M]'s block and punches him!"
												M.powerlevel -= (usr.maxpowerlevel / rand(8,25))
												M.powerlevel = round(M.powerlevel)
												M.blocking = 0
												flick("sparhit", M)
												flick("sparpunch", usr)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.random = rand(1,3)
												M.KO()
												if(usr.random == 3)
													usr.maxpowerlevel += rand(1,3)

											else
												view(8) << "<font color = blue><i>[M] blocks [usr]'s attack!"
										if(M.blocking == 0)
											usr.random = rand(1,5)
											if(usr.random == 5)
												usr << "<font color = blue><i>[usr] stumbles and misses!"
											if(usr.random == 4)
												usr << "<font color = blue><i>[usr] smashes [M] right in the face!"
												M.powerlevel -= (usr.powerlevel / rand(15,25))
												M.powerlevel = round(M.powerlevel)
												flick("sparhit", M)
												flick("sparpunch", usr)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.random = rand(1,3)
												M.KO()
												if(usr.random == 3)
													usr.maxpowerlevel += rand(1,3)
											if(usr.random == 3)
												usr << "<font color = blue><i>[M] counters [usr]'s attack and punches him in the face!"
												usr.powerlevel -= (M.maxpowerlevel / rand(15,25))
												usr.powerlevel = round(usr.powerlevel)
												flick("sparhit", usr)
												flick("sparpunch", M)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.KO()
											if(usr.random == 2)
												usr << "<font color = blue><i>[usr] punches [M] in the shoulder!"
												usr.powerlevel -= (M.maxpowerlevel / rand(15,25))
												usr.powerlevel = round(usr.powerlevel)
												flick("sparhit", usr)
												flick("sparpunch", M)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.KO()
											else
												usr << "<font color = blue><i>[usr] punches [M] in the stomach."
												M.powerlevel -= (usr.powerlevel / rand(15,20))
												M.powerlevel = round(M.powerlevel)

												flick("sparhit", M)
												flick("sparpunch", usr)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.random = rand(1,3)
												M.KO()
												if(usr.random == 3)
													usr.maxpowerlevel += rand(1,3)











//kick///


obj
	spar
		verb
			Kick(mob/M in oview(1))
				set src in oview(1)
				set category = "Training"
				if(usr.flight == 1)
					usr << "Not while flying!"
				if(usr.resting==1)
					usr<<"Not while resting!"
				if(usr.flight == 0&&usr.resting==0)
					if(usr.spar == 0)
						usr << "You need to be sparring!"
					if(usr.spar == 1)
						if(usr.ko == 1)
							usr << "You are knocked out at the moment..."
						if(usr.ko == 0)
							if(usr.blocking == 1)
								usr << "Not while blocking!"
							if(usr.blocking == 0)
								if(M.spar == 0)
									usr << "He's not ready to spar."
								if(M.spar == 1)
									if(M.ko == 1)
										usr << "You can't kick a man when he's down..."
									if(M.ko == 0)
										if(M.blocking == 1)
											usr.random = rand(1,3)
											if(usr.random == 3)
												view(8) << "<font color = blue><i>[usr] breaks [M]'s block and kicks him!"
												M.powerlevel -= (usr.maxpowerlevel / rand(15,20))
												M.powerlevel = round(M.powerlevel)
												M.blocking = 0
												flick("sparhit", M)
												flick("sparkick", usr)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.random = rand(1,3)
												M.KO()
												if(usr.random == 3)
													usr.maxpowerlevel += rand(1,3)

											else
												view(8) << "<font color = blue><i>[M] blocks [usr]'s kick!"
										if(M.blocking == 0)
											usr.random = rand(1,5)
											if(usr.random == 5)
												usr << "<font color = blue><i>[usr] stumbles and misses!"
											if(usr.random == 4)
												usr << "<font color = blue><i>[usr] kick [M] right in the face!"
												M.powerlevel -= (usr.powerlevel / rand(15,30))
												M.powerlevel = round(M.powerlevel)
												flick("sparhit", M)
												flick("sparkick", usr)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.random = rand(1,3)
												M.KO()
												if(usr.random == 3)
													usr.maxpowerlevel += rand(1,3)
											if(usr.random == 3)
												usr << "<font color = blue><i>[M] counters [usr]'s attack and kicks him in the groin!"
												usr.powerlevel -= (M.maxpowerlevel / rand(15,25))
												usr.powerlevel = round(usr.powerlevel)
												flick("sparhit", usr)
												flick("sparkick", M)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.random = rand(1,3)
												M.KO()
												if(usr.random == 3)
													usr.maxpowerlevel += rand(1,3)
											if(usr.random == 2)
												usr << "<font color = blue><i>[usr] kick [M] in the shoulder!"
												usr.powerlevel -= (M.maxpowerlevel / rand(15,25))
												usr.powerlevel = round(usr.powerlevel)
												flick("sparhit", usr)
												flick("sparkick", M)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.KO()
												if(usr.random == 3)
													usr.maxpowerlevel += rand(1,3)
											else
												usr << "<font color = blue><i>[usr] kick [M] in the stomach."
												M.powerlevel -= (usr.powerlevel / rand(15,20))
												M.powerlevel = round(M.powerlevel)

												flick("sparhit", M)
												flick("sparkick", usr)
												M.icon_state = "sparstand"
												usr.icon_state = "sparstand"
												usr.random = rand(1,3)
												M.KO()
												if(usr.random == 3)
													usr.maxpowerlevel += rand(1,3)





			Block()
				set src in oview(1)
				set category = "Training"
				if(usr.flight == 1)
					usr << "Not while flying."
				if(usr.resting==1)
					usr<< "Not while resting"
				if(usr.flight == 0&&usr.resting==0)
					if(usr.spar == 0)
						usr << "You need to be in sparring first."
					if(usr.spar == 1)
						if(usr.blocking == 1)
							usr << "You relieve your blocking."
							view(8) << "<font color = blue><i>[usr] relieves from his blocking."
							usr.blocking = 0
							usr.move = 1
							usr.icon_state = "sparstand"
						//	usr.style = 'style-calming.dmi'
						//	usr.stylename = "Calming"
						else
							usr << "You put your guards up."
							view(8) << "<font color = blue><i>[usr] puts his guards up."
							usr.blocking = 1
							usr.move = 0
							usr.icon_state = "sparblock"
							usr.style = 'style-blocking.dmi'
							usr.stylename = "Blocking"

			Spar()
				set src in oview(1)
				set category = "Training"
				if(usr.flight == 1)
					usr << "Not while flying."
				if(usr.flight == 0)
					if(usr.spar == 1)
						view(8) << "<font color = blue><i>[usr] is done sparring."
						usr.spar = 0
						usr.icon_state = ""

					else
						view(8) << "<font color = blue><i>[usr] begins sparring."
						usr.spar = 1
						usr.icon_state = "sparstand"


			Kiblast(mob/M in oview(1))
				set src in oview(1)
				set category = "Training"
				set name = "Ki Blast"
				if(usr.kiin == 1)
					usr << "You are ki-blasting right now!"
				if(usr.kiin == 0)
					if(usr.flight == 1)
						usr << "Not while flying!"
					if(usr.resting==1)
						usr<<"Not while Resting"
					if(usr.flight == 0&&usr.resting==0)
						if(usr.spar == 0)
							usr << "You need to be sparring!"
						if(usr.spar == 1)
							if(usr.ko == 1)
								usr << "You are knocked out at the moment..."
							if(usr.ko == 0)
								if(usr.blocking == 1)
									usr << "Not while blocking!"
								if(usr.blocking == 0)
									if(M.spar == 0)
										usr << "He's not ready to spar."
									if(M.spar == 1)
										if(M.ko == 1)
											usr << "You can't kick a man when he's down..."
										if(M.ko == 0)
											if(M.blocking == 1)
												usr.powerlevel -= 100
												usr.kiin = 1
												if(usr.powerlevel <= 0)
													usr.KO()
													usr << "You have been knocked out from a lack of energy."
												if(usr.powerlevel >= 1)
													usr.icon_state = "sparback"

													usr.overlays += /obj/ki
													M.kiloc = M.loc
													sleep(15)
													usr.icon_state = ""
													usr.overlays -= /obj/ki
													usr.random = rand(1,2)
													if(usr.random == 1)
														if(M.loc == M.kiloc)
															s_missile(/obj/ki, usr, M)
															view(8) << "<font color = blue><i>[M] deflects [usr]'s blast!!"
															sleep(5)
															s_missile(/obj/ki, usr, M)

														else
															view(8) << "<font color = blue><i>[M] had stepped out of the way, causing the ki blast to go by him!"
															s_missile(/obj/ki, usr, M)

													if(usr.random == 2)
														if(M.loc == M.kiloc)
															s_missile(/obj/ki, usr, M)
															view(8) << "<font color = blue><i>[M] deflects [usr]'s blast!!"
															sleep(5)
															s_missile(/obj/ki, usr, M)

														else
															view(8) << "<font color = blue><i>[M] gets hit by the ki-blast as his blocking is dispatched!!"
															s_missile(/obj/ki, usr, M)
															M.overlays += /obj/kihit
															sleep(5)
															M.overlays -= /obj/kihit
															M.powerlevel -= 200
															M.KO()

															usr.maxpowerlevel += rand(1,15)
											if(M.blocking == 0)
												usr.icon_state = "sparback"
												usr.loc=locate(usr.x+1,usr.y,usr.z)
												usr.overlays += /obj/ki
												M.kiloc = M.loc
												sleep(15)
												usr.icon_state = ""
												usr.overlays -= /obj/ki
												usr.random = rand(1,2)
												if(M.loc == M.kiloc)
													view(8) << "<font color = blue><i>[M] gets hit by the ki-blast of [usr]!!"
													s_missile(/obj/ki, usr, M)
													M.overlays += /obj/kihit
													sleep(5)
													M.overlays -= /obj/kihit
													M.powerlevel -= 200
													usr.maxpowerlevel += rand(1,15)
													M.KO()
												else
													view(8) << "<font color = blue><i>[M] had stepped out of the way, causing the ki blast to go by him!"
													s_missile(/obj/ki, usr, M)

													usr.kiin = 0








obj
	halofront
		icon = 'skills.dmi'
		icon_state = "halofront"
		layer = MOB_LAYER + 50
	haloback
		icon = 'skills.dmi'
		icon_state = "haloback"


	blueunderdmi
		icon = 'clothes-blueunder.dmi'
		layer = MOB_LAYER + 9

	blueunder
		name = "Blue Underclothing"
		icon = 'clothes-blueunder.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'clothes-blueunder.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'clothes-blueunder.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

	blackunder
		name = "Black Underclothing"
		icon = 'clothes-blackunder.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'clothes-blackunder.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'clothes-blackunder.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)


	blackgidmi
		icon = 'clothes-blackgi.dmi'
		layer = MOB_LAYER + 11
	bluegidmi
		icon = 'clothes-bluegi.dmi'
		layer = MOB_LAYER + 11

	bluegi
		name = "Blue Gi"
		icon = 'clothes-bluegi.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'clothes-bluegi.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'clothes-bluegi.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
	orangeunderdmi
		icon = 'clothes-orangeunder.dmi'
		layer = MOB_LAYER + 11

	orangeunder
		name = "Orange Clothes"
		icon = 'clothes-orangeunder.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'clothes-orangeunder.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'clothes-orangeunder.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

	blackgi
		name = "Black Gi"
		icon = 'clothes-blackgi.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'clothes-blackgi.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'clothes-blackgi.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
	namekgi
		name = "Namekian Gi"
		icon = 'namekgi.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'namekgi.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'namekgi.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
	turben
		name = "Turban"
		icon = 'turben.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'turben.dmi'
					usr << "You remove the [src.name]."


				else
					src.worn = 1
					usr.overlays += 'turben.dmi'
					usr << "You wear the [src.name]."

			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
	cape
		name = "White Cape"
		icon = 'cape.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'cape.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'cape.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
	orangegi
		name = "Orange Gi"
		icon = 'clothes-orangegi.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'clothes-orangegi.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'clothes-orangegi.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
	saiyanarmor
		name = "Saiya-jin Armor"
		icon = 'saiyanarmor.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'saiyanarmor.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'saiyanarmor.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

obj
	Helicopter00
		icon = 'Helicopter.dmi'
		icon_state = "0,0"
		density = 1
	Helicopter10
		icon = 'Helicopter.dmi'
		icon_state = "1,0"
		density = 1
	Helicopter20
		icon = 'Helicopter.dmi'
		icon_state = "2,0"
		density = 1
	Helicopter01
		icon = 'Helicopter.dmi'
		icon_state = "0,1"
		density = 1
	Helicopter11
		icon = 'Helicopter.dmi'
		icon_state = "1,1"
		density = 1
	Helicopter21
		icon = 'Helicopter.dmi'
		icon_state = "2,1"
		density = 1
	Helicopter12
		icon = 'Helicopter.dmi'
		icon_state = "1,2"
		density = 1
	Helicopter13
		icon = 'Helicopter.dmi'
		icon_state = "1,3"
		density = 1
	royalsaiyan
		name = "Royal Saiya-jin Armor"
		icon = 'saiyanarmor4.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'saiyanarmor4.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'saiyanarmor4.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
	blackelite
		name = "Elite Saiya-jin Armor (Black)"
		icon = 'saiyanarmor5.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'saiyanarmor5.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'saiyanarmor5.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

	blueelite
		name = "Elite Saiya-jin Armor (Blue)"
		icon = 'saiyanarmor3.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'saiyanarmor3.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'saiyanarmor3.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

	custom_armor
		name = "Custom Armor"
		icon = 'saiyanarmor2.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'saiyanarmor2.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'saiyanarmor2.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)



	elitesaiyanarmor
		name = "Elite Saiya-jin Armor"
		icon = 'saiyanarmor2.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'saiyanarmor2.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'saiyanarmor2.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

	bootglovedmi
		icon = 'gloves-boots.dmi'
		layer = MOB_LAYER + 11

	boxingglove
		name = "Boxing Gloves"
		icon = 'boxing.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'boxing.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'boxing.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)


	GogetaArmor
		name = "Gogeta's Vest"
		icon = 'GogetaVest.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'GogetaVest.dmi'
					usr << "You remove [src.name]."
				else
					src.worn = 1
					usr.overlays += 'GogetaVest.dmi'
					usr << "You wear [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
	Androidchip
		name = "Android Chip"
		icon = 'Androidchip.dmi'
		verb
			Install()
				if(usr.race == "Android")
					if(usr.chips<10)
						set category = "Inventory"
						set src in oview(1)
						Move(usr)
						usr.powerlevel+=usr.maxpowerlevel/5
						usr.chips+=1
						var/aura = 'whiteaura.dmi'
						aura += rgb(usr.customred,usr.customgreen,usr.customblue)
						usr.underlays += aura
						usr.overlays+='elec.dmi'

						usr<<"You feel much change inside of you, you become much stronger"
						sleep(5000)
						usr.overlays-='elec.dmi'
						if (usr.powerlevel>=usr.maxpowerlevel)
							usr.powerlevel=usr.maxpowerlevel
						del src
					else
						usr<<"You cant install anymore"
				else
					usr<<"You arent an android!"

	GotenkArmor
		name = "Gotenk's Vest"
		icon = 'GotenkVest.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'GotenkVest.dmi'
					usr << "You remove [src.name]."
				else
					src.worn = 1
					usr.overlays += 'GotenkVest.dmi'
					usr << "You wear [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
	bootglove
		name = "White Boots and Gloves"
		icon = 'gloves-boots.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'gloves-boots.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'gloves-boots.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
//Gravitron//
obj/GravitronIcon
	icon = 'turfs8.dmi'
	icon_state = "gravity"
obj/Gravitron
	icon = 'turfs8.dmi'
	icon_state = "gravity"
	density = 1
	verb
		Gravity()
			set category = "Train"
			set src in oview(1)
			var/howmuch = input("How much gravity would you like? (Note, it is suggested to be atleast 1000 powerlevel before gravity training.)") as num|null
			if(howmuch < 0)
				usr << "<b>Thats not possible."
			if(howmuch == 1||howmuch == 0)
				usr.grav = 0
				usr << "<b>You turn off the gravity...."
			if(howmuch > 1 && howmuch <= 50000)
				if(usr.grav >= 1)
					usr << "<b>Please set the gravity to 0 first."
				if(usr.grav == 0||usr.grav == null)
					usr << "<b>You hear the machine turn on..."
					usr.grav = howmuch
					sleep(20)
					usr.playergravity()
			if(howmuch > 50000)
				usr << "<b>The gravitron cannot withstand more than 50000x gravity."
		Get()
			set category = "Inventory"
			set src in oview(1)
			if(usr.z==4)
				usr << "You pick up the Gravitron!"
			else
				usr << "No"
		Drop()
			set category = "Inventory"
			set src in oview(1)
			if(usr.z==4)
				usr << "You drop the Gravitron!"
				src.loc=locate(usr.x,usr.y,usr.z)
			else
				usr << "No"
obj/Gravitrontwo
	icon = 'turfs8.dmi'
	icon_state = "gravity"
	density = 1
	verb
		Gravity()
			set category = "Training"
			set src in oview(1)
			var/howmuch = input("How much gravity would you like? (Note, it is suggested to be atleast 1000 powerlevel before gravity training.)") as num|null
			if(howmuch < 0)
				usr << "<b>Thats not possible."
			if(howmuch == 1||howmuch == 0)
				usr.grav = 0
				usr << "<b>You turn off the gravity...."
			if(howmuch > 1 && howmuch <= 10000000)
				if(usr.grav >= 1)
					usr << "<b>Please set the gravity to 0."
				if(usr.grav == 0||usr.grav == null)
					usr << "<b>You hear the machine turn on..."
					usr.grav = howmuch
					sleep(20)
					usr.playergravity()
			if(howmuch > 10000000)
				usr << "<b>The gravitron cannot withstand more than 10000000x gravity."
		Get()
			set category = "Inventory"
			set src in oview(1)
			if(usr.z==4)
				usr << "You pick up the Gravitron Two!"
			else
				usr << "No"
		Drop()
			set category = "Inventory"
			set src in oview(1)
			if(usr.z==4)
				usr << "You drop the Gravitron Two!"
				src.loc=locate(usr.x,usr.y,usr.z)
			else
				usr << "No"

obj/afk
	icon= 'afk.dmi'
	icon_state = "afk"
	layer = 50


obj/Gravitronthree
	icon = 'gravitron3.bmp'
	density = 1
	verb
		Gravity()
			set category = "Training"
			set src in oview(1)
			var/howmuch = input("How much gravity would you like? (Note, too much gravity is deadly.)") as num|null
			if(howmuch < 0)
				usr << "<b>Thats not possible."
			if(howmuch == 1||howmuch == 0)
				usr.grav = 0
				usr << "<b>You turn off the gravity...."
			if(howmuch > 1 && howmuch <= 1000000000000000000)
				if(usr.grav >= 1)
					usr << "<b>Please set the gravity to 0."
				if(usr.grav == 0||usr.grav == null)
					usr << "<b>You hear the machine turn on..."
					usr.grav = howmuch
					sleep(20)
					usr.playergravity()
			if(howmuch > 1000000000000000000)
				usr << "<b>The gravitron cannot withstand more than 1000000000000000000x gravity."

mob
	proc
		playergravity()
			if(usr.grav != 0)
				var/success = rand(1,6)
				if(success == 1 || success == 2)
					usr << "You feel the gravity pull down on you. You seem stronger."
					usr.powerlevel -= usr.grav * (rand(1,20))
					if(usr.powerlevel <= 0)
						usr.Die()
					if(usr.powerlevel >= 1)
						usr.maxpowerlevel += usr.grav / (rand(1,50))
						usr.maxpowerlevel = round(usr.maxpowerlevel)
					spawn(40)
						if(usr.grav == 0)
							usr.powerlevel += 0
						else
							usr.playergravity()
				if(success == 3 || success == 5)
					usr << "You feel yourself getting use to the gravity."
					usr.powerlevel -= usr.grav * (rand(1,10))
					if(usr.powerlevel <= 0)
						usr.Die()
					if(usr.powerlevel >= 1)
						usr.maxpowerlevel += usr.grav / (rand(1,50))
						usr.maxpowerlevel = round(usr.maxpowerlevel)
					spawn(40)
						if(usr.grav == 0)
							usr.powerlevel += 0
						else
							usr.playergravity()
				if(success == 4 || success == 6)
					usr << "You feel the full force of the gravity!!"
					usr.powerlevel -= usr.grav * (rand(10,25))
					if(usr.powerlevel <= 0)
						usr.Die()
					if(usr.powerlevel >= 1)
						usr.maxpowerlevel += usr.grav / (rand(1,50))
						usr.maxpowerlevel = round(usr.maxpowerlevel)
					spawn(40)
						if(usr.grav == 0)
							usr.powerlevel += 0
						else
							usr.playergravity()

				else
					return
				usr.maxpowerlevel += 1
			else
				return



obj
	green_scouter
		icon = 'green-scouter.dmi'
		layer = MOB_LAYER + 5
		name = "Class III Scouter"
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'green-scouter.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'green-scouter.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Scan(mob/M in view(8))
				set category = "Inventory"
				if(src.worn == 1)

					view(8) << "<font color = blue><i>[usr] points a scouter at [M]."
					if(M.powerlevel >= 3000000)
						usr << "<b>Your scouter cannot read [M]'s powerlevel."
					if(M.powerlevel < 3000000)
						usr << "<b>[M] : [M.powerlevel]"
				if(src.worn == 0)
					usr << "You must be wearing it."
			Search()
				set category = "Inventory"
				usr << "<B>Your location: ([usr.x],[usr.y])"
				for(var/mob/M in world)
					if(M.z == usr.z)
						usr << "<B>[M.name]'s location: ([M.x],[M.y])"
		 			if(M.z != usr.z)
		 				usr << "<b>[M.name]'s location points off into the distance."
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

obj
	custom_scouter
		icon = 'custom-scouter.dmi'
		layer = MOB_LAYER + 5
		name = "Custom Scouter"
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'custom-scouter.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'custom-scouter.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Scan(mob/M in view(8))
				set category = "Inventory"
				if(src.worn == 1)

					view(8) << "<font color = blue><i>[usr] points a scouter at [M]."
					if(M.powerlevel >= 100000000)
						usr << "<b>Your scouter cannot read [M]'s powerlevel."
					if(M.powerlevel < 100000000)
						usr << "<b>[M] : [M.powerlevel]"
				if(src.worn == 0)
					usr << "You must be wearing it."
			Search()
				set category = "Inventory"
				usr << "<B>Your location: ([usr.x],[usr.y])"
				for(var/mob/M in world)
					if(M.z == usr.z)
						usr << "<B>[M.name]'s location: ([M.x],[M.y])"
		 			if(M.z != usr.z)
		 				usr << "<b>[M.name]'s location points off into the distance."
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

obj
	red_scouter
		icon = 'red-scouter.dmi'
		layer = MOB_LAYER + 5
		name = "Class II Scouter"
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'red-scouter.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'red-scouter.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Scan(mob/M in view(8))
				set category = "Inventory"
				if(src.worn == 1)

					view(8) << "<font color = blue><i>[usr] points a scouter at [M]."
					if(M.powerlevel >= 1000000)
						usr << "<b>Your scouter cannot read [M]'s powerlevel."
					if(M.powerlevel < 1000000)
						usr << "<b>[M] : [M.powerlevel]"
				if(src.worn == 0)
					usr << "You must be wearing it."
			Search()
				set category = "Inventory"
				usr << "<B>Your location: ([usr.x],[usr.y])"
				for(var/mob/M in world)
					if(M.z == usr.z)
						usr << "<B>[M.name]'s location: ([M.x],[M.y])"
		 			if(M.z != usr.z)
		 				usr << "<b>[M.name]'s location points off into the distance."
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)

obj
	yellow_scouter
		icon = 'yellow-scouter.dmi'
		layer = MOB_LAYER + 5
		name = "Class IV Scouter"
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'yellow-scouter.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'yellow-scouter.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Scan(mob/M in view(8))
				set category = "Inventory"
				if(src.worn == 1)

					view(8) << "<font color = blue><i>[usr] points a scouter at [M]."
					if(M.powerlevel >= 1000000000000000000000000)
						usr << "<b>Your scouter cannot read [M]'s powerlevel."
					if(M.powerlevel < 10000000000000000000000)
						usr << "<b>[M] : [M.powerlevel]"
				if(src.worn == 0)
					usr << "You must be wearing it."

			Search()
				set category = "Inventory"
				usr << "<B>Your location: ([usr.x],[usr.y])"
				for(var/mob/M in world)
					usr << "<B>[M.name]'s location: ([M.x],[M.y],[M.z])"

			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
obj
	GM_scouter
		icon = 'glasses.dmi'
		layer = MOB_LAYER + 5
		name = "GM Class Scouter"
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'glasses.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'glasses.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Scan(mob/M in view(8))
				set category = "Inventory"
				if(src.worn == 1)
					view(8) << "<font color = blue><i>[usr] points a scouter at [M]."
					usr << "<b><font face=arial><font color=blue><font size=2>[M] : [M.powerlevel]"
					usr << "<b><font face=arial><font color=blue><font size=2>Max Powerlevel : [M.maxpowerlevel]"
					usr << "<b><font face=arial><font color=blue><font size=2>Special attributes : [M.attribute]"
					usr << "<b><font face=arial><font color=blue><font size=2>Appears to be a(n) : [M.race]"
					usr << "<b><font face=arial><font color=blue><font size=2>Sense to be: [M.state]"
					usr << "<b><font face=arial><font color=blue><font size=2>Punchstrength : [M.punchstrength]"
					usr << "<b><font face=arial><font color=blue><font size=2>Kickstrength : [M.kickstrength]"
					usr << "<b><font face=arial><font color=blue><font size=2>Defense : [M.defense]"
					usr << "<b><font face=arial><font color=blue><font size=2>Alignment : [M.alignment]"
				if(src.worn == 0)
					usr << "You must be wearing it."
			Search()
				set category = "Inventory"
				usr << "<B>Your location: ([usr.x],[usr.y])"
				for(var/mob/M in world)
					usr << "<B>[M.name]'s location: ([M.x],[M.y],[M.z])"
			Get()
				if(usr.gm==1)
					set category = "Inventory"
					set src in oview(1)
					Move(usr)
				else
					alert("You cannot pick this up!")

obj
	blue_scouter
		icon = 'blue-scouter.dmi'
		layer = MOB_LAYER + 5
		name = "Class I Scouter"
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'blue-scouter.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'blue-scouter.dmi'
					usr << "You wear the [src.name]."

			Scan(mob/M in view(8))
				set category = "Inventory"
				if(src.worn == 1)

					view(8) << "<font color = blue><i>[usr] points a scouter at [M]."
					if(M.powerlevel >= 500000)
						usr << "<b>Your scouter cannot read [M]'s powerlevel."
					if(M.powerlevel < 500000)
						usr << "<b>[M] : [M.powerlevel]"
				if(src.worn == 0)
					usr << "You must be wearing it."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Search()
				set category = "Inventory"
				if(src.worn == 1)

					usr << "<B>Your location: ([usr.x],[usr.y])"
					for(var/mob/M in world)
						if(M.z == usr.z)
							usr << "<B>[M.name]'s location: ([M.x],[M.y])"
			 			if(M.z != usr.z)
			 				usr << "<b>[M.name]'s location points off into the distance."
				if(src.worn == 0)
					usr << "You must be wearing it."
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
obj
	halo
		icon = 'halo.dmi'
		layer = MOB_LAYER + 999
mob
	proc
		bubbles()
			src.random = rand(1,4)
			if(src.random == 1)
				src.x += 1
			if(src.random == 2)
				src.x -= 1
			if(src.random == 3)
				src.y += 1
			if(src.random == 4)
				src.y -= 1
			spawn(5)
				src.bubbles()
mob
	proc
		blarn()
			src.random = rand(1,4)
			if(src.random == 1)
				src.x += 1
			if(src.random == 2)
				src.x -= 1
			if(src.random == 3)
				src.y += 1
			if(src.random == 4)
				src.y -= 1
			for(var/mob/M in oview(1))
				M.powerlevel = 0
				M.Die()
			spawn(5)
				src.bubbles()


obj
	heal
		icon = 'turfs.dmi'
		icon_state = "healing"
		name = "Healing Pod"
		layer = MOB_LAYER + 9999999999999
		verb
			Heal()
				set category = "Training"
				set src in oview(1)
				usr.playerheal()
				usr.heal = 1

mob
	proc
		playerheal()
			if(usr.heal == 0||null)
				usr.powerlevel += 0
			if(usr.heal == 1)
				if(usr.powerlevel >= usr.maxpowerlevel)
					usr.powerlevel = usr.maxpowerlevel
					usr.heal = 0
				if(usr.powerlevel < usr.maxpowerlevel)
					usr.powerlevel += 1
					spawn(1)
						usr.playerheal()

obj
	assim
		icon = 'turfs.dmi'
		icon_state = "assim"
		layer = MOB_LAYER + 9999999999999999999999999999999999999999999999

obj
	Gdonut
		icon ='Donut.dmi'
		icon_state ="Donut"
		layer = MOB_LAYER + 9999999999999999999999999999999999999999999999

obj
	Saiba_Machine
		icon = 'turfs.dmi'
		icon_state = "saibameen"
		density = 1
		ssj = 0
		verb
			Saibaman()
				set category = "Extra"
				set name = "Saibaman"
				set src in oview(1)
				if(src.ssj == 1)
					usr << "<b>You need to wait 30 seconds before releasing another one."
				if(src.ssj == 0)
					new /mob/monsters/saibaman(locate(src.x+1,src.y,src.z))
					new /mob/monsters/saibaman(locate(src.x-1,src.y,src.z))
					src.ssj = 1
					sleep(300)
					src.ssj = 0

obj/sbomb
	icon = 'turfs.dmi'
	icon_state = "sbomb"
	density = 0






obj
	Create
		verb
			Create()
				set category = "Skills"
				set name = "Create an Object"
				switch(input("What do you want to make? (Warning, this takes away your maximum powerlevel to make things)","Create an object") in list ("Scouter","Armor","Nothing"))
					if("Scouter")
						switch(input("What kind of Scouter?","Scouter") in list ("Class I","Class II","Class III"))
							if("Class I")
								if(usr.maxpowerlevel < 200)
									usr << "You are too weak too!"
								if(usr.maxpowerlevel >= 200)
									new /obj/blue_scouter(locate(usr.x,usr.y-1,usr.z))
									view(8) << "<i>[usr] holds out his arm as he makes a Class I Scouter!"
									usr.maxpowerlevel -= 200
							if("Class II")
								if(usr.maxpowerlevel < 500)
									usr << "You are too weak too!"
								if(usr.maxpowerlevel >= 500)
									new /obj/red_scouter(locate(usr.x,usr.y-1,usr.z))
									view(8) << "<i>[usr] holds out his arm as he makes a Class II Scouter!"
									usr.maxpowerlevel -= 500
							if("Class III")
								if(usr.maxpowerlevel < 1500)
									usr << "You are too weak too!"
								if(usr.maxpowerlevel >= 1500)
									new /obj/green_scouter(locate(usr.x,usr.y-1,usr.z))
									view(8) << "<i>[usr] holds out his arm as he makes a Class III Scouter!"
									usr.maxpowerlevel -= 1500
					if("Armor")
						switch(input("What kind of Armor?","Scouter") in list ("Plain","Elite","Royal"))
							if("Plain")
								if(usr.maxpowerlevel < 500)
									usr << "You are too weak too!"
								if(usr.maxpowerlevel >= 500)
									new /obj/saiyanarmor(locate(usr.x,usr.y-1,usr.z))
									view(8) << "<i>[usr] holds out his arm as he makes a Saiyajin Armor!"
									usr.maxpowerlevel -= 500
							if("Elite")
								if(usr.maxpowerlevel < 1500)
									usr << "You are too weak too!"
								if(usr.maxpowerlevel >= 1500)
									new /obj/elitesaiyanarmor(locate(usr.x,usr.y-1,usr.z))
									view(8) << "<i>[usr] holds out his arm as he makes an Elite Saiyajin Armor!"
									usr.maxpowerlevel -= 1500
							if("Royal")
								if(usr.maxpowerlevel < 3000)
									usr << "You are too weak too!"
								if(usr.maxpowerlevel >= 3000)
									new /obj/royalsaiyan(locate(usr.x,usr.y-1,usr.z))
									view(8) << "<i>[usr] holds out his arm as he makes a Royal Saiyajin Armor!"
									usr.maxpowerlevel -=3000
obj
	kshoot
		icon = 'turfs.dmi'
		icon_state = "des"

obj
	kien
		icon = 'turfs.dmi'
		icon_state = "des"


obj
	kienzan
		verb
			Kienzan(mob/M in oview(8))
				set name = "Destructo Disk"
				set category = "Ki Blast"
				if(M.npp == 0||M.npp == null)
					if(usr.kame == 1)
						usr << "You are currently charging something."
					if(usr.kame == 0||usr.kame == null)
						var/dam = input("How much do you want to put into this?") as num
						if(dam >= usr.maxpowerlevel)
							usr << "Thats too strong."
						if(dam < usr.maxpowerlevel && dam<=3000000)
							usr.icon_state = "des"
							sleep(rand(10,20))
							var/snart = new /obj/kien(locate(usr.x,usr.y+1,usr.z))
							sleep(rand(10,30))
							usr <<"Destructo Disc!!"
							sleep(100)
							del(snart)
							s_missile(/obj/kien,usr,M)
							M.powerlevel-=dam
							usr.icon_state = ""
							M.Die()
							usr.KO()
						else
							usr <<"Destructo Disk cannot hold that much power"
obj
	bluesword
		name = "Blue Sword"
		icon = 'blue sword.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'blue sword.dmi'
					usr << "You remove the [src.name]."
					usr.powerlevel -= 1000000
					usr.punchstrength -= 1000000
					usr.kickstrength -= 1000000
				else
					src.worn = 1
					usr.overlays += 'blue sword.dmi'
					usr << "You wear the [src.name]."
					usr.powerlevel += 1000000
					usr.punchstrength += 1000000
					usr.kickstrength += 1000000
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
obj
	redsword
		name = "Red Sword"
		icon = 'red sword.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'red sword.dmi'
					usr << "You remove the [src.name]."
					usr.powerlevel -= 1000000
				else
					src.worn = 1
					usr.overlays += 'red sword.dmi'
					usr << "You wear the [src.name]."
					usr.powerlevel += 1000000
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
obj
	blazers
		name = "Blazers"
		icon = 'weapons.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'weapons.dmi'
					usr << "You remove the [src.name]."
					usr.powerlevel -= 2000000
				else
					src.worn = 1
					usr.overlays += 'weapons.dmi'
					usr << "You wear the [src.name]."
					usr.powerlevel += 2000000
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
obj
	redlightning
		name = "Red Electricity"
		icon = 'redlighting.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'redlighting.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'redlighting.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
obj
	Sunglasses
		name = "Sunglasses"
		icon = 'glasses.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'glasses.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'glasses.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
obj
	whitelighting
		name = "White Electricity"
		icon = 'whitelighting.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'whitelighting.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'whitelighting.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
obj
	greenlightning
		name = "Green Electricity"
		icon = 'greenlightning.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'greenlightning.dmi'
					usr << "You remove the [src.name]."
				else
					src.worn = 1
					usr.overlays += 'greenlightning.dmi'
					usr << "You wear the [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
obj
	SpacePod
		icon = 'turfs6.dmi'
		icon_state = "pod2"
		density = 1
obj
	beermug
		icon = 'furniture.dmi'
		icon_state = "beermug"
		name = "Beer Mug"
		verb
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set category = "Inventory"
				set src in oview(1)
				Move(usr)
			Drink()
				set category = "Inventory"
				usr.powerlevel = usr.powerlevel/2
				usr << "<b>You feel woozie as you guzzle the beer."
				del(src)
				usr.ko = 1
				view() <<"[usr] is unconscious!"
				usr << "You fall down from drunken-ness!"
				sleep(40)
				usr.ko = 0

	GM_Vest
		name = "GM Vest"
		icon = 'GM Vest.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'GM Vest.dmi'
					usr << "You remove [src.name]."
				else
					src.worn = 1
					usr.overlays += 'GM Vest.dmi'
					usr << "You wear [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				if(usr.gm==1)
					set category = "Inventory"
					set src in oview(1)
					Move(usr)
				else
					alert("You cannot pick this up!")
	GM_Coat
		name = "GM Coat"
		icon = 'Black Coat.dmi'
		worn = 0
		verb
			Wear()
				set category = "Inventory"
				if(src.worn == 1)
					src.worn = 0
					usr.overlays -= 'Black Coat.dmi'
					usr << "You remove [src.name]."
				else
					src.worn = 1
					usr.overlays += 'Black Coat.dmi'
					usr << "You wear [src.name]."
			Drop()
				set category = "Inventory"
				if(src.worn == 1)
					usr << "Not while its being worn."
				if(src.worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				if(usr.gm==1)
					set category = "Inventory"
					set src in oview(1)
					Move(usr)
				else
					alert("You cannot pick this up!")
// BEGIN_INTERNALS
// END_INTERNALS
// BEGIN_FILE_DIR
#define FILE_DIR .
// END_FILE_DIR
// BEGIN_PREFERENCES
// END_PREFERENCES
// BEGIN_INCLUDE
// END_INCLUDE

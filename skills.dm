obj
	spiritbomb
		verb
			sbomb(mob/M in oview(8))
				set name = "Spirit Bomb"
				set category = "Ki Blast"
				if(usr.kame == 1)
					usr << "You are firing something already."
				if(usr.kame == 0)
					var/dam = input("How much do you wish to put into the spirit bomb?") as num|null
					if(dam < 0)
						usr << "You cant fire that"
						return 0
					if(dam > usr.maxpowerlevel)
						view(8) << "[usr] explodes from putting too much energy in the Spirit Bomb."
						usr.powerlevel = 0
						usr.Die()
					if(dam <= usr.maxpowerlevel)
						view(8) << "[usr] begins charging a Spirit Bomb!!!</u></b>"
						var/snart = new /obj/sbomb(locate(usr.x,usr.y+1,usr.z))
						usr.icon_state = "sbomb"
						usr.kame = 1
						loop
						sleep(100)

						switch(input("Do you wish to fire the spirit bomb??or continue charging.", "Spirit Bomb", text) in list ("Fire", "Charge"))
							if ("Fire")
								del(snart)
								usr.kame = 0
								usr.icon_state=""
								s_missile('sbomb.dmi',usr,M)


								sleep(5)
								M.powerlevel -= dam
								usr.powerlevel -= dam
								usr.KO()
								M.Die()
							if ("Charge")
								dam+=(dam/10)
								goto loop




obj
	it
		verb
			Instant_Transmission(mob/M in world)
				set name = "Instant Transmission"
				set category = "Ki Blast"
				if(usr.dead == 1)
					usr<<"You can't use IT when you are Dead!"
					if(findText("[usr.knowmob]","[M.name]")==0)
						usr << "You cannot seem to remember [M] well... You better use Remember on him."
					else
						for(var/mob/P in oview(1))
							if(P.npp == 1||P.npc == 2||P.gm == 1)
								usr << "<b>You cannot bring [P.name] with you."
							else
								P.loc=locate(M.x,M.y+1,M.z)
								P << "<b>[usr] brings you to [M] with Instant Transmission."
						flick("IT",usr)
						sleep(2)
						usr.x = M:x
						usr.y = M:y-1
						usr.z = M:z
						usr.safe = 0
						usr << "You Instant Transmission to [M]."
						M << "[usr] blurs in front of you."





obj
	regen
		verb
			Regeneration()
				set name = "Regeneration"
				set category = "Skills"
				if(usr.tech == 1)
					usr << "You feel yourself stop healing."
					usr.tech = 0
				else
					usr << "You feel yourself begin healing."
					usr.tech = 1
					usr.techcheck()

obj
	techwork
		verb
			Tech_Workings()
				set name = "Technical Workings"
				set category = "Skills"
				if(usr.tech == 1)
					usr << "You turn off your Technical Workings."
					usr.tech = 0
				else
					usr << "You turn on your Technical Workings."
					usr.tech = 1
					usr.techcheck()

obj
	wrap
		verb
			Wrap(mob/M in oview(8))
				set name = "Wrap"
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




							else
								view(8) << "<font color = blue><i>[M] had stepped out of the way, causing the wrap to go by him!"

obj
	GalacticDonut
		verb
			GalacticDonut(mob/M in oview(8))
				set name = "GalacticDonut"
				set category = "Battle"
				if(usr.ased == 1)
					usr << "<b>You have used that to recently!!</b>"
				if(usr.ased == 0)
					if(usr.spar == 1)
						usr << "<b>You cant while sparring."
					if(usr.spar == 0)
						if(usr.flight == 1)
							usr << "<b>You are too busy to! (You are flying)."
						if(usr.resting==1)
							usr<<"You are Resting"
						if(usr.flight == 0&&usr.resting==0)
							M.kiloc = M.loc
							s_missile('Gdonut.dmi',usr,M)
							view(8) << "[usr.name] launches an Galactic Donut attack at [M.name]!"
							sleep(5)
							if(M.loc == M.kiloc)
								usr.ased = 1
								view(8) << "<font color = blue><i>[M] gets held by [usr]'s Galactic Donut!!"
								sleep(5)
								M.move = 0
								M.overlays += /obj/Gdonut
								sleep(200)
								usr.ased = 0
								M.overlays -= /obj/Gdonut
								M.move = 1




							else
								view(8) << "<font color = blue><i>[M] had stepped out of the way, causing the Galactic Donut to go by him!"


obj
	splitform
		verb
			Multiply()
				set name = "Multiply!"
				set category = "Battle"
				if(usr.spar == 1)
					usr << "<b>You cant while sparring."
				if(usr.spar == 0)
					if(usr.flight == 1)
						usr << "<b>You are too busy to! (You are flying)."
					if(usr.flight == 0)
						new /mob/monsters/Sin_shenron (locate(usr.x,usr.y+1,usr.z))
						usr << "<font size = 1><font color = green>A new <font size = 3>Sin shenron<font size = 1> is born!"


obj
	kiabsorb
		verb
			Ki_Absorb()
				set name = "Ki Absorb"
				set category = "Battle"
				if(usr.spar == 1)
					usr << "<b>You cant while sparring."
				if(usr.spar == 0)
					if(usr.flight == 1)
						usr << "<b>Not while flying!"
					if(usr.resting==1)
						usr<<"You are resting"
					if(usr.flight == 0&&usr.resting==0)
						if(usr.absorb == 1)
							usr << "<b>You are currently waiting to absorb."
						if(usr.absorb == 0)
							view(8) << "<b><font color = blue>[usr.name] gets ready to absorb."
							usr.absorb = 1
							sleep(50)
							usr.absorb = 0

obj
	shadowspar
		verb
			Shadow_Spar()
				set name="Shadow Spar"
				set category="Skills"
				if(usr.flight == 1)
					usr << "Not while flying."
					return
				if (usr.meditate==1)
					usr<<"Not while meditating"
					return
				flick("sparfury", usr)
				usr.move = 60
				usr.icon_state = ""
				usr.exp += (rand(10,60))
				usr.meditate = 0
				usr.levelcheck()
				usr.FlightLearn()
				usr.AuraMake()
				usr.AuraTechLearn()
				usr.FocusLearn()
obj
	bukujutsu
		verb
			Fly()
				set name = "Fly"
				set category = "Skills"
				if(usr.spar == 1)
					usr << "Not while sparring."
				if(usr.spar == 0)
					if(usr.flight == 1)
						usr << "You float to the ground..."
						usr.density = 1
						usr.flight = 0
						usr.meditate = 0
						usr.icon_state = ""
					else
						usr << "You take to the skies!"
						usr.density = 0
						usr.flight = 1
						usr.meditate = 0
						usr.icon_state = "buku"

obj
	aura
		verb
			powerup()
				set name = "Power Up"
				set category = "Skills"
				if(usr.powered == null||1||0)
					if(usr.powerlevel >= usr.maxpowerlevel)
						usr << "You're at full powerlevel."
					if(usr.powerlevel < usr.maxpowerlevel)
						var/n=input("Power up to what Power level?","Set PL")as num
						if(n<=usr.powerlevel)
							usr<<"Your power level is already higher then that!"
							return
						if(n>usr.maxpowerlevel)
							n=usr.maxpowerlevel
						usr.dir=2
						usr.icon_state="ssj"
						usr << "<B>An aura flickers around you."
						var/aura = 'whiteaura.dmi'
						aura += rgb(usr.customred,usr.customgreen,usr.customblue)
						usr.underlays += aura
						poweruploop
						if(usr.powerlevel >= n)
							usr.underlays -=aura
							usr.powerlevel=n
						if(usr.powerlevel < n)
							usr.powerlevel += (usr.maxpowerlevel / rand(8,10))
							usr.powerlevel = round(usr.powerlevel)
							sleep(50)
							goto poweruploop
						usr << "You finish powering up."
						usr.icon_state=""
						usr.underlays -= aura
						usr.overlays -= /obj/ray
						usr.ptime = 1
						sleep(1800)
						usr.ptime = 0




			powerdown()
				set name = "Power Down"
				set category = "Skills"
				var/amount = input("What powerlevel do you wish to powerdown to?", "Power Down") as num|null
				if(amount >= usr.powerlevel)
					usr << "<b>You must power-up for that."
				if(amount < usr.powerlevel)
					if(amount < 0)
						usr << "<b>You dont want to die, do you?"
					if(amount >= 1)
						usr << "<b>You lower your powerlevel to <font color = blue>[amount]</font>."
						oview(20) << "<i><font color = blue>You sense a powerlevel drop in the distance."
						usr.powerlevel = amount
						usr.overlays -= 'whiteaura.dmi'
						usr.overlays -= /obj/whiteaura
						usr.overlays -= 'whiteaura.dmi'
						usr.overlays -= /obj/whiteaura
						usr.overlays -= 'whiteaura.dmi'
						usr.overlays -= /obj/whiteaura
						usr.overlays -= 'whiteaura.dmi'
						usr.overlays -= /obj/whiteaura


obj
	focus
		verb
			Focus()
				set name = "Focus"
				set category = "Skills"
				set desc = "To focus inner strength."
				if(usr.ptime == 1)
					usr << "You cant seem to store it."
				if(usr.ptime == 0)
					if(usr.focused == 1)
						usr << "You are focused already."
					if(usr.focused == 0)
						var/amount = input("How much powerlevel do you wish to focus?", "Focus") as num|null
						if(amount < 0)
							usr << "You cant focus that"
							return 0
						if(amount > (usr.maxpowerlevel * 1.5))
							usr << "<b>You begin to feel the energy absorb into  you...."
							sleep(20)
							view(8) << "<font color = blue><i>[usr] explodes while focusing energy into himself!"
							usr.powerlevel = 0
							usr.Die()
						if(amount <= (usr.maxpowerlevel * 1.5))
							usr << "<b>You begin to feel the energy absorb into you...."
							usr.focused = 1
							sleep(20)
							usr.powerlevel = amount
							sleep(300)
							if(usr.powerlevel <= usr.maxpowerlevel)
								usr.powerlevel += 0
								usr.ptime = 1
								usr.focused = 0
								sleep(3000)
								usr.ptime = 0
							if(usr.powerlevel > usr.maxpowerlevel)
								usr.powerlevel = usr.maxpowerlevel
								usr << "<b>The energy escapes from you."
								usr.ptime = 1
								usr.focused = 0
								sleep(3000)
								usr.ptime = 0







obj
	Kaioken
		verb
			Kaioken()
				set category = "Skills"
				var/amount = input("What level of Kaioken?") as num|null
				if(amount == 0||amount == null)
					usr << "<b>You begin to release your kaioken...."
					sleep(rand(50,150))
					usr.kaioken = 0
					if(usr.powerlevel < usr.maxpowerlevel)
						usr.powerlevel += 0
					if(usr.powerlevel >= usr.maxpowerlevel)
						usr.powerlevel = usr.maxpowerlevel
					usr.underlays -= 'kaioaura.dmi'
					usr.overlays-='elec.dmi'
				if(amount >= 1)
					if(amount > (usr.maxpowerlevel / 1000))
						usr << "<b>From too much pressure, you explode under Kaioken!!!"
						view(8) << "<b>[usr] explodes from the use of Kaioken!"
						usr.powerlevel = 0
						usr.Die()
					if(amount <= (usr.maxpowerlevel / 1000) && usr.ssj==0)
						if(usr.kaioken == 1)
							usr << "You need to wait."
						if(usr.kaioken == 0)
							if(amount>=300)
								if(usr.race=="Saiya-jin"||usr.race=="Halfbreed")
									usr<<"You go Giji Super Sayajin!"
									view(8) << "<font color = red><b>GIJI SUPERSAIYAJIN!!!!!"
								else
									view(8) << "<font color = red><b>SUPER KAOKEN!!!"
								amount = round(amount)
								usr.powerlevel += (amount * 1000)
								usr.powerlevel = round(usr.powerlevel)
								usr.overlays+='elec.dmi'
								usr.kaiokenstrain()
								usr.underlays += 'kaioaura.dmi'
								usr.kaioken = 1
							else
								amount = round(amount)
								usr.powerlevel += (amount * 1000)
								usr.powerlevel = round(usr.powerlevel)
								view(8) << "<font color = red><b>KAIOKEN!!!"
								usr.kaiokenstrain()
								usr.underlays += 'kaioaura.dmi'
								usr.kaioken = 1

					else
						usr << "Cant use Kaioken and be a Super Saiyan"

obj
	Zanzoken
		verb
			Zanzoken()
				set category = "Battle"
				if(usr.invisibility == 1)
					usr << "You stop using Zanzoken."
					usr.invisibility = 0
					usr.zanzoken = 0
				else
					usr << "You start using Zanzoken."
					flick("zan",usr)
					sleep(5)
					usr.invisibility = 1
					usr.zanzoken = 1
					testing
					if(usr.zanzoken == 1)
						sleep(5)
						usr.powerlevel -= rand(100,200)
						if(usr.powerlevel <= 1000)
							usr << "Your power level has dropped too low, Zanzoken wore off!"
							usr.invisibility = 0
						else
							goto testing

//Blasts//
obj
	kame
		icon = 'turfs.dmi'
		icon_state = "Kame"
		layer = MOB_LAYER + 99
obj
	renzuko
		icon='kame.dmi'
		icon_state="Renzuko"
		layer = MOB_LAYER + 99



obj
	Kamehameha
		verb
			Kamehameha(mob/M in oview(8))
				set name = "Kame Hame Ha"
				set category = "Ki Blast"
				var/amount = input("How much energy do you wish to put into it?") as num|null
				amount = round(amount)


				if(amount >= 1)
					if(amount > usr.powerlevel)
						usr.kame = 1
						usr.overlays += /obj/kame
						sleep(10)
						view(8) << "<font color = red>[usr]:<font color = white> <tt>Kaaaa....."
						sleep(5)
						view(8) << "<font color = red>[usr]:<font color = white> <tt>Meeee....."
						sleep(10)
						view(8) << "<font color = red>[usr]:<font color = white> <tt>Haaaa....."
						sleep(5)
						view(8) << "<font color = red>[usr]:<font color = white> <tt>Meeee....."
						sleep(10)
						view(8) << "<font color = red>[usr]:<font color = white> <tt>HAAAA!!!!!"
						view(8) << "<font color = red>From putting too much energy in the Kame Hame Ha wave, [usr] explodes!"
						usr.overlays -= /obj/kame
						usr.powerlevel = 0
						usr.kame = 0
						usr.overlays -= /obj/kame
						usr.Die()
						return
					if(amount <= usr.powerlevel)
						usr.kame = 1
						usr.overlays += /obj/kame
						sleep(10)
						view(8) << "<font color = red>[usr]:<font color = white> <tt>Kaaaa....."
						sleep(5)
						view(8) << "<font color = red>[usr]:<font color = white> <tt>Meeee....."
						sleep(10)
						view(8) << "<font color = red>[usr]:<font color = white> <tt>Haaaa....."
						sleep(5)
						view(8) << "<font color = red>[usr]:<font color = white> <tt>Meeee....."
						sleep(10)
						view(8) << "<font color = red>[usr]:<font color = white> <tt>HAAAA!!!!!"
						usr.overlays -= /obj/kame
						if(M.z == usr.z)
							usr.overlays -= /obj/kame
							usr.Beam()
							usr.kame = 0
							usr.powerlevel -= amount*2
							if(M.absorb == 1)
								view(8) << "[M] absorbs [usr]'s Kame Hame ha!"
								M.powerlevel += amount
							if(M.absorb == 0)
								M.powerlevel -= amount
								view(8) << "<font color = red>[usr] shoots a Kame Hame Ha at [M]!!!"
							M.Die()
							usr.KO()
						else
							usr << "<b>You launch your Kame Hame Ha, but [M] is out of sight."
							usr.overlays -= /obj/kame
							usr.kame = 0

obj
	BigBang
		verb
			BigBang(mob/M in oview(8))
				set name = "Big Bang"
				set category = "Ki Blast"
				if(usr.kame == 1)
					usr << "<tt>You are currently using a blast"
				if(usr.kame == 0)
					var/amount = input("How much energy do you wish to put into it?") as num|null
					amount = round(amount)

					if(amount >= 1)
						if(amount > usr.powerlevel)
							usr.kame = 1
							usr.overlays += /obj/kame
							view(8) << "<font color = red>[usr]:<font color = white> <tt>Big"
							sleep(30)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>Bang"
							sleep(30)
							sleep(30)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>ATTACK!!!"
							view(8) << "<font color = red>From putting too much energy in the Big Bang Attack, [usr] explodes!"
							usr.overlays -= /obj/kame
							usr.powerlevel = 0
							usr.kame = 0
							usr.Die()
						if(amount <= usr.powerlevel)
							usr.kame = 1
							usr.overlays += /obj/kame
							view(8) << "<font color = red>[usr]:<font color = white> <tt>Big"
							sleep(20)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>Bang"
							sleep(20)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>ATTACK!!!"
							usr.overlays -= /obj/kame
							if(M.z == usr.z)
								usr.overlays -= /obj/kame
								s_missile('kame.dmi', usr, M)
								usr.kame = 0
								usr.powerlevel -= amount
								if(M.absorb == 1)
									view(8) << "[M] absorbs [usr]'s Big Bang attack!"
									M.powerlevel += amount
								if(M.absorb == 0)
									if(M.powerlevel >= usr.powerlevel)
										M.random = rand(1,3)
										if(M.random == 3)
											view(8) << "[M] reflects [usr]'s blast back at him!"
											s_missile('bigbang.dmi', M, usr)
											usr.powerlevel -= amount
											usr.Die()
										else

											view(8) << "<font color = red>[usr] shoots a Big Bang Attack at [M]!!!"
											M.powerlevel -= amount
									else
										view(8) << "<font color = red>[usr] shoots a Big Bang Attack at [M]!!!"
										M.powerlevel -= amount

										M.Die()
										usr.KO()
							else
								usr << "<b>You launch your Big Bang Attack, but [M] is out of sight."
								usr.overlays -= /obj/kame
								usr.kame = 0
obj
	Masenko
		verb
			Masenko(mob/M in oview(8))
				set name = "Masenko"
				set category = "Ki Blast"
				if(usr.kame == 1)
					usr << "<tt>You are currently using a blast"
				if(usr.kame == 0)
					var/amount = input("How much energy do you wish to put into it?") as num|null
					amount = round(amount)

					if(amount >= 1)
						if(amount > usr.powerlevel)
							usr.kame = 1
							usr.overlays += /obj/kame
							view(8) << "<font color = red>[usr]:<font color = white> <tt>Ma..."
							sleep(30)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>senko...."
							sleep(30)
							sleep(30)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>HAAAA!!!"
							view(8) << "<font color = red>From putting too much energy in the Masenko Attack, [usr] explodes!"
							usr.overlays -= /obj/kame
							usr.powerlevel = 0
							usr.kame = 0
							usr.Die()
						if(amount <= usr.powerlevel)
							usr.kame = 1
							usr.overlays += /obj/kame
							view(8) << "<font color = red>[usr]:<font color = white> <tt>Ma..."
							sleep(20)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>senko..."
							sleep(20)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>HAAAA!!!"
							usr.overlays -= /obj/kame
							if(M.z == usr.z)
								usr.overlays -= /obj/kame
								s_missile('kame2.dmi', usr, M)
								usr.kame = 0
								usr.powerlevel -= amount
								if(M.absorb == 1)
									view(8) << "[M] absorbs [usr]'s Masenko!"
									M.powerlevel += amount
								if(M.absorb == 0)
									if(M.powerlevel >= usr.powerlevel)
										M.random = rand(1,3)
										if(M.random == 3)
											view(8) << "[M] reflects [usr]'s blast back at him!"
											s_missile('kame2.dmi', M, usr)
											usr.powerlevel -= amount
											usr.Die()
										else

											view(8) << "<font color = red>[usr] shoots a Masenko at [M]!!!"
											M.powerlevel -= amount
									else
										view(8) << "<font color = red>[usr] shoots a Masenko at [M]!!!"
										M.powerlevel -= amount

										M.Die()
										usr.KO()
							else
								usr << "<b>You launch your Masenko, but [M] is out of sight."
								usr.overlays -= /obj/kame
								usr.kame = 0
obj
	FinalFlash
		verb
			FinalFlash(mob/M in oview(8))
				set name = "Final Flash"
				set category = "Ki Blast"
				if(usr.kame == 1)
					usr << "<tt>You are currently using a blast"
				if(usr.kame == 0)
					var/amount = input("How much energy do you wish to put into it?") as num|null
					amount = round(amount)

					if(amount >= 1)
						if(amount > usr.powerlevel)
							usr.kame = 1
							usr.overlays += /obj/kame
							view(8) << "<font color = red>[usr]:<font color = white> <tt>Final......"
							sleep(30)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>Flash...."
							sleep(30)
							sleep(30)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>HAAAA!!!"
							view(8) << "<font color = red>From putting too much energy in the Final Flash Attack, [usr] explodes!"
							usr.overlays -= /obj/kame
							usr.powerlevel = 0
							usr.kame = 0
							usr.Die()
						if(amount <= usr.powerlevel)
							usr.kame = 1
							usr.overlays += /obj/kame
							view(8) << "<font color = red>[usr]:<font color = white> <tt>Final..."
							sleep(20)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>Flash..."
							sleep(20)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>HAAAA!!!"
							usr.overlays -= /obj/kame
							if(M.z == usr.z)
								usr.overlays -= /obj/kame
								s_missile('kame3.dmi', usr, M)
								usr.kame = 0
								usr.powerlevel -= amount
								if(M.absorb == 1)
									view(8) << "[M] absorbs [usr]'s Final Flash!"
									M.powerlevel += amount
								if(M.absorb == 0)
									if(M.powerlevel >= usr.powerlevel)
										M.random = rand(1,3)
										if(M.random == 3)
											view(8) << "[M] reflects [usr]'s blast back at him!"
											s_missile('kame3.dmi', M, usr)
											usr.powerlevel -= amount
											usr.Die()
										else

											view(8) << "<font color = red>[usr] shoots a Final Flash at [M]!!!"
											M.powerlevel -= amount
									else
										view(8) << "<font color = red>[usr] shoots a Final Flash at [M]!!!"
										M.powerlevel -= amount

										M.Die()
										usr.KO()
							else
								usr << "<b>You launch your Final Flash, but [M] is out of sight."
								usr.overlays -= /obj/kame
								usr.kame = 0
obj
	SpecialBeamCannon
		verb
			SpecialBeamCannon(mob/M in oview(8))
				set name = "Special Beam Cannon"
				set category = "Ki Blast"
				if(usr.kame == 1)
					usr << "<tt>You are currently using a blast"
				if(usr.kame == 0)
					var/amount = input("How much energy do you wish to put into it?") as num|null
					amount = round(amount)

					if(amount >= 1)
						if(amount > usr.powerlevel)
							usr.kame = 1
							usr.overlays += /obj/kame
							view(8) << "<font color = red>[usr]:<font color = white> <tt>SPECIAL......"
							sleep(30)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>BEAM...."
							sleep(30)
							sleep(30)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>CANNON!!!"
							view(8) << "<font color = red>From putting too much energy in the special beam cannon, [usr] explodes!"
							usr.overlays -= /obj/kame
							usr.powerlevel = 0
							usr.kame = 0
							usr.Die()
						if(amount <= usr.powerlevel)
							usr.kame = 1
							usr.overlays += /obj/kame
							view(8) << "<font color = red>[usr]:<font color = white> <tt>SPECIAL..."
							sleep(20)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>BEAM..."
							sleep(20)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>CANNON!!!"
							usr.overlays -= /obj/kame
							if(M.z == usr.z)
								usr.overlays -= /obj/kame
								usr.Beam2('kame4.dmi', usr, M)
								usr.kame = 0
								usr.powerlevel -= amount
								if(M.absorb == 1)
									view(8) << "[M] absorbs [usr]'s Special Beam Cannon!"
									M.powerlevel += amount
								if(M.absorb == 0)
									if(M.powerlevel >= usr.powerlevel)
										M.random = rand(1,3)
										if(M.random == 3)
											view(8) << "[M] reflects [usr]'s blast back at him!"
											usr.Beam2()
											usr.powerlevel -= amount
											usr.Die('kame4.dmi', usr, M)
										else

											view(8) << "<font color = red>[usr] shoots a Special Beam Cannon at [M]!!!"
											M.powerlevel -= amount
									else
										view(8) << "<font color = red>[usr] shoots a Special Beam Cannon at [M]!!!"
										M.powerlevel -= amount

										M.Die()
										usr.KO()
							else
								usr << "<b>You launch your Special Beam Cannon, but [M] is out of sight."
								usr.overlays -= /obj/kame
								usr.kame = 0
obj
	DonDonPa
		verb
			DonDonPa(mob/M in oview(8))
				set name = "Dondonpa"
				set category = "Ki Blast"
				if(usr.kame == 1)
					usr << "<tt>You are currently using a blast"
				if(usr.kame == 0)
					var/amount = input("How much energy do you wish to put into it?") as num|null
					amount = round(amount)

					if(amount >= 1)
						if(amount > usr.powerlevel)
							usr.kame = 1
							usr.overlays += /obj/kame
							view(8) << "<font color = red>[usr]:<font color = white> <tt>Don......"
							sleep(30)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>Don...."
							sleep(30)
							sleep(30)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>PA!!!"
							view(8) << "<font color = red>From putting too much energy in the DonDonPa, [usr] explodes!"
							usr.overlays -= /obj/kame
							usr.powerlevel = 0
							usr.kame = 0
							usr.Die()
						if(amount <= usr.powerlevel)
							usr.kame = 1
							usr.overlays += /obj/kame
							view(8) << "<font color = red>[usr]:<font color = white> <tt>Don..."
							sleep(20)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>Don..."
							sleep(20)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>PA!!!"
							usr.overlays -= /obj/kame
							if(M.z == usr.z)
								usr.overlays -= /obj/kame
								s_missile('kame5.dmi', usr, M)
								usr.kame = 0
								usr.powerlevel -= amount
								if(M.absorb == 1)
									view(8) << "[M] absorbs [usr]'s Dondonpa!"
									M.powerlevel += amount
								if(M.absorb == 0)
									if(M.powerlevel >= usr.powerlevel)
										M.random = rand(1,3)
										if(M.random == 3)
											view(8) << "[M] reflects [usr]'s blast back at him!"
											s_missile('kame5.dmi', M, usr)
											usr.powerlevel -= amount
											usr.Die()
										else

											view(8) << "<font color = red>[usr] shoots a Dondonpa at [M]!!!"
											M.powerlevel -= amount
									else
										view(8) << "<font color = red>[usr] shoots a Dondonpa at [M]!!!"
										M.powerlevel -= amount

										M.Die()
										usr.KO()
							else
								usr << "<b>You launch your Dondonpa, but [M] is out of sight."
								usr.overlays -= /obj/kame
								usr.kame = 0
obj
	Burning
		verb
			Burning(mob/M in oview(8))
				set name = "BurningAttack"
				set category = "Ki Blast"
				if(usr.kame == 1)
					usr << "<tt>You are currently using a blast"
				if(usr.kame == 0)
					var/amount = input("How much energy do you wish to put into it?") as num|null
					amount = round(amount)

					if(amount >= 1)
						if(amount > usr.powerlevel)
							usr.kame = 1
							usr.overlays += /obj/kame
							view(8) << "<font color = red>[usr]:<font color = white> <tt>*moves arms like crazy*......"
							sleep(30)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>BURNING...."
							sleep(30)
							sleep(30)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>ATTACK!!!"
							view(8) << "<font color = red>From putting too much energy in the Burning Attack, [usr] explodes!"
							usr.overlays -= /obj/kame
							usr.powerlevel = 0
							usr.kame = 0
							usr.Die()
						if(amount <= usr.powerlevel)
							usr.kame = 1
							usr.overlays += /obj/kame
							view(8) << "<font color = red>[usr]:<font color = white> <tt>*moves arms like crazy*"
							sleep(20)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>BURNING..."
							sleep(20)
							view(8) << "<font color = red>[usr]:<font color = white> <tt>ATTACK!!!"
							usr.overlays -= /obj/kame
							if(M.z == usr.z)
								usr.overlays -= /obj/kame
								s_missile('kame6.dmi', usr, M)
								usr.kame = 0
								usr.powerlevel -= amount
								if(M.absorb == 1)
									view(8) << "[M] absorbs [usr]'s Burning Attack!"
									M.powerlevel += amount
								if(M.absorb == 0)
									if(M.powerlevel >= usr.powerlevel)
										M.random = rand(1,3)
										if(M.random == 3)
											view(8) << "[M] reflects [usr]'s blast back at him!"
											s_missile('kame6.dmi', M, usr)
											usr.powerlevel -= amount
											usr.Die()
										else

											view(8) << "<font color = red>[usr] shoots a Burning Attack at [M]!!!"
											M.powerlevel -= amount
									else
										view(8) << "<font color = red>[usr] shoots a Burning Attack at [M]!!!"
										M.powerlevel -= amount

										M.Die()
										usr.KO()
							else
								usr << "<b>You launch your Burning Attack, but [M] is out of sight."
								usr.overlays -= /obj/kame
								usr.kame = 0

obj
	Renzuko
		verb
			Renzuko(mob/M in oview(8))
				set name = "Renzuko Energy Dan"
				set category = "Ki Blast"
				if(usr.kame == 1)
					usr << "<tt>You are currently using a blast"
				if(usr.kame == 0)
					var/amount =usr.powerlevel/50
					amount = usr.powerlevel/50

					if(amount >= 1)
						if(usr.powerlevel>1000)
							usr.kame = 1
							view(8) << "<font color = red>[usr]:<font color = white> <tt>Renzuko Energy Dan!!"
							sleep(20)
							usr.overlays += /obj/renzuko
							view(8) << "<font color = red>[usr]:<font color = white> <tt>HA,HA,HA,HA,HA,HA!!!"
							sleep(2)
							usr.powerlevel-=500
							if(M.z == usr.z)
								usr.overlays -= /obj/renzuko
								s_missile('kame7.dmi', usr, M)
								sleep(5)
								s_missile('kame7.dmi', usr, M)
								sleep(5)
								s_missile('kame7.dmi', usr, M)
								sleep(5)
								s_missile('kame7.dmi', usr, M)
								sleep(5)
								s_missile('kame7.dmi', usr, M)
								sleep(5)
								s_missile('kame7.dmi', usr, M)
								usr.kame = 0
								sleep(7)
								usr.overlays -= /obj/renzuko

								if(M.absorb == 0||M.absorb==1)
									if(M.powerlevel >= usr.powerlevel)
										M.random = rand(1,3)
										if(M.random == 3)
											view(8) << "[M] reflects [usr]'s blast back at him!"
											s_missile('kame7.dmi', M, usr)
											usr.powerlevel -= amount
											usr.Die()
										else

											view(8) << "<font color = red>[usr] shoots a barrage of ki blasts at [M]!!!"
											M.powerlevel -= amount
											M.powerlevel -= amount
											M.powerlevel -= amount
											M.powerlevel -= amount
											M.powerlevel -= amount
											M.powerlevel -= amount
									else
										view(8) << "<font color = red>[usr] shoots a barrage of ki blasts at [M]!!!"
										M.powerlevel -= amount
										M.powerlevel -= amount
										M.powerlevel -= amount
										M.powerlevel -= amount
										M.powerlevel -= amount
										M.powerlevel -= amount

										M.Die()
										usr.KO()
							else
								usr << "<b>You launch your Ki Blasts, but [M] is out of sight."
								usr.overlays -= /obj/renzuko
								usr.kame = 0
obj
	SeekerMissle
		verb
			SeekerMissle(mob/M as mob in world)
				set name = "Seeker Missle"
				set category = "Ki Blast"
				if(usr.kame == 1)
					usr << "<tt>You are currently using a blast"
				if(usr.kame == 0)
					var/amount = input("How much energy do you wish to put into it?") as num|null
					amount = round(amount)

					if(amount >= 1)
						if(amount > usr.powerlevel)
							usr.kame = 1
							usr.overlays += /obj/kame
							view(8) << "<font color = white><tt>Acquiring target..."
							sleep(30)
							view(8) << "<font color = white><tt>Locking onto [M]"
							sleep(30)
							view(8) << "<font color = white><tt>Launching missle"
							view(8) << "<font color = red>From putting too much energy in the Seeker Missle, [usr] explodes!"
							usr.overlays -= /obj/kame
							usr.powerlevel = 0
							usr.kame = 0
							usr.Die()
						if(amount <= usr.powerlevel)
							usr.kame = 1
							usr.overlays += /obj/kame
							world << "<font color = yellow><tt>Acquiring target..."
							sleep(30)
							world << "<font color = yellow><tt>Locking onto [M]"
							sleep(40)
							world << "<font color = yellow><tt>Launching missle"
							sleep(10)
							usr.overlays -= /obj/kame
							if(M.z == usr.z)
								usr.overlays -= /obj/kame
								s_missile('kame3.dmi', usr, M)
								usr.kame = 0
								usr.powerlevel -= amount
								usr.powerlevel = usr.maxpowerlevel
								if(M.absorb == 1)
									view(8) << "[M] survives [usr]'s Seeker Missle!"
									M.powerlevel += amount
									usr.powerlevel = usr.maxpowerlevel
								if(M.absorb == 0)
									if(M.powerlevel >= usr.powerlevel)
										M.random = rand(1,3)
										if(M.random == 3)
											view(8) << "[M] reflects [usr]'s Seeker missle!"
											s_missile('kame3.dmi', M, usr)
											usr.powerlevel -= amount
											usr.powerlevel = usr.maxpowerlevel
										else

											view(8) << "<font color = red>[usr] fires a Seeker Missle at [M]!!!"
											M.powerlevel -= amount
									else
										view(8) << "<font color = red>[usr] fires a Seeker Missle at [M]!!!"
										M.powerlevel -= amount
										sleep(40)
										usr.powerlevel = usr.maxpowerlevel

										M.Die()
										usr.KO()
							else
								usr << "<b>Target lost"
								usr.powerlevel = usr.maxpowerlevel
								usr.overlays -= /obj/kame
								usr.kame = 0
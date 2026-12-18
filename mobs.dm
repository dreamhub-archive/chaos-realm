atom/movable
	var
		absorba=0
		absorb=0
		zanzoken = 0
		earthballs = 0
		Munlock = 0
		hasfused=0
		gmlevel = 0
		gotdb1 =0
		gotdb2 = 0
		gotdb3 = 0
		gotdb4 = 0
		gotdb5 = 0
		gotdb6 = 0
		gotdb7 = 0
		haschip=0
		oocname = "Player"
		guildname = ""
		guildrank = ""
		knowmob = {""}
		dam=0
		afk = 0
		corner = {""}
		powerlevel
		maxpowerlevel
		punchstrength=1
		kickstrength=1
		defense=1
		chips=0
		mother
		dying=0
		father
		move
		resting
		haswished=0
		oicon
		oname
		transone
		transtwo
		ooc
		rhair = 0
		flevel
		chose
		ntalk
		en
		entime
		trainpl
		talky
		tayio
		bhair = 0
		ghair = 0
		ack
		gm
		moon
		hash = 0
		farkd
		customred
		customblue
		customgreen
		aura
		ooh
		gave
		follow
		plarper
		portarra
		training
		kame = 0
		fuse
		medtime
		angered
		kak
		npc=0
		befriend
		ragename
		faceicon
		slap
		maxbase
		klevel
		plevel
		opl
		gonessj
		counter
		ssj = 0
		unlock
		tapion
		oldzenni
		ofaceicon
		gainzenni
		rage
		ased
		heal
		state
		talk
		tech
		safe
		maxstamina
		knowledge
		bubbles
		race
		alignment
		title
		npp = 0
		gravtime
		zenni
		kaioken
		prefix
		powered
		ko
		blocking
		spar
		ptime
		kiloc
		kiin
		dead
		focustech
		focustechlearn
		bangtechlearn
		focused
		worn
		attribute
		master
		grav
		kitech
		auratech
		kicolor
		combo
		focus
		kitechlearn
		auratechlearn
		kicolorlearn
		focuslearn
		kaiolearn
		spiritlearn
		itlearn
		style
		stylename
		hair
		lift
		random
		meditate
		flight = 0
		flightlearn
		str=10
		def=5
		ki=100
		int=0
		bp=0
		sp=0

mob/proc
	updatee()
		usr.powerlevel += 0
		usr.icon = usr.icon
		sleep(5)

mob/var/exp=0
mob/var/level=1
mob
	Stat()
		statpanel("Statistics")
		stat("[src.name]")
		stat("Guild:","[src.guild]")
		stat("Guild Rank:","[src.guildrank]")
		stat("Level:","[src.level]")
		stat("Experience:","[round(src.exp)]")
		stat("Next level:","[round(src.expn)]")
		stat("Powerlevel:", "[round(src.powerlevel)]/[round(src.maxpowerlevel)]")
		stat("Punch:", "[round(src.punchstrength)]")
		stat("Kick:", "[round(src.kickstrength)]")
		stat("Defense:", "[round(src.defense)]")
		stat("Knowledge:","[src.knowledge]")
		stat("Zenni:", "[src.zenni]")
		stat("Alignment:", "[src.alignment]")
		stat("Attributes:","[src.attribute]")
		stat("Dragonballs:","[src.earthballs]")
		stat("X,Y Coordinates:","[src.x],[src.y]")

mob
	proc
		meditate()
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
				sleep(20)
				usr.meditate()
mob
	verb
		Remember(mob/M in oview(8))
			set category = "Skills"
			if(findText("[usr.knowmob]","[M.name]")==1)
				usr << "You already know [M]!"
			else
				if(istype(M,/mob/monsters/))
					usr << "You try to remember [M], but you can't find any good thoughts!"
				else
					if(M.gm == 1)
						usr << "You cannot remember Gods."
						return
					else
						usr.knowmob += "[M.name] "
						usr << "You try to remember [M], and you succeed!"


		Aura_on()
			set category = "Skills"
			var/aura = 'whiteaura.dmi'
			aura += rgb(usr.customred,usr.customgreen,usr.customblue)
			usr.underlays += aura
		Aura_off()
			set category = "Skills"
			view()<<sound(null,0,0,1)
			usr.underlays=0
		Drop_DragonBalls()
			set category = "Inventory"
			var/DB1 = "1 Star DragonBall"
			var/DB2 = "2 Star DragonBall"
			var/DB3 = "3 Star DragonBall"
			var/DB4 = "4 Star DragonBall"
			var/DB5 = "5 Star DragonBall"
			var/DB6 = "6 Star DragonBall"
			var/DB7 = "7 Star DragonBall"
			var/None = "Cancel"
			var/list/menu = new()
			if(usr.gotdb1==1)
				menu += DB1
			if(usr.gotdb2==1)
				menu += DB2
			if(usr.gotdb3==1)
				menu += DB3
			if(usr.gotdb4==1)
				menu += DB4
			if(usr.gotdb5==1)
				menu += DB5
			if(usr.gotdb6==1)
				menu += DB6
			if(usr.gotdb7==1)
				menu += DB7
			menu+=None
			var/result = input("Drop Which DragonBall?", "DragonBall Drop") in menu
			if(result==DB1)
				if(usr.gotdb1==1)
					usr.gotdb1=0
					new /obj/dragonballs/earth1(locate(usr.x,usr.y,usr.z))
			if(result==DB2)
				if(usr.gotdb2==1)
					usr.gotdb2=0
					new /obj/dragonballs/earth2(locate(usr.x,usr.y,usr.z))
			if(result==DB3)
				if(usr.gotdb3==1)
					usr.gotdb3=0
					new /obj/dragonballs/earth3(locate(usr.x,usr.y,usr.z))
			if(result==DB4)
				if(usr.gotdb4==1)
					usr.gotdb4=0
					new /obj/dragonballs/earth4(locate(usr.x,usr.y,usr.z))
			if(result==DB5)
				if(usr.gotdb5==1)
					usr.gotdb5=0
					new /obj/dragonballs/earth5(locate(usr.x,usr.y,usr.z))
			if(result==DB6)
				if(usr.gotdb6==1)
					usr.gotdb6=0
					new /obj/dragonballs/earth6(locate(usr.x,usr.y,usr.z))
			if(result==DB7)
				if(usr.gotdb7==1)
					usr.gotdb7=0
					new /obj/dragonballs/earth7(locate(usr.x,usr.y,usr.z))
			checkdbz()
		Meditate()
			set category = "Skills"
			if(usr.flight == 1)
				usr << "Not while flying."
				return
			if (usr.resting==1)
				usr<< "Not while resting"
				return
			if(usr.meditate == 1)
				if(usr.medtime == 1)
					usr << "You need to wait a five seconds before continuing meditating."
				if(usr.medtime == 0||usr.medtime == null)
					usr.medtime=1
					usr << "<b>You stop meditating."
					usr.move = 1
					usr.icon_state = ""
					sleep(50)
					usr.meditate = 0
					usr.medtime = 0
			else
				usr << "<b>You begin meditating."
				usr.npp=0
				usr.icon_state = "meditate"
				usr.dir=2
				usr.move = 0
				usr.meditate = 1
				usr.meditate()


mob
	Guy
		icon='Ocean Freeze.dmi'
		icon_state="Train"
		npc = 2
		dir=8
		verb
			Talk()
				set src in oview(1)
				set category="Communication"
				switch(alert("Do you wish to learn how to Shadow Spar?","Guy","Yes","No"))
					if("Yes")
						if(usr.level>=10)
							new/obj/shadowspar(usr)
							alert("He teaches you to Shadow Spar!","New Skill")
						else
							alert("Your too weak now! Come back when your stronger","Guy")


mob
	verb
		Say(msg as text)
			set category = "Communication"
			if(usr.talk == 1)
				view(8) << "<font size = 2> [usr]<font color=blue> says: <tt>[msg]</tt>"
				worldlog +="[usr.key] says [msg]!"+"<br>"
				WorldLogSave()
			else
				usr<<"You have been muted!"

		Worldsay(msg as text)
			set category = "Communication"
			if(usr.talk==1)
				msg=copytext(msg,1,400)
				world<<"(<font color = white>[usr.guildname]<tt>)(<font color = green>[usr.guildrank]<font color = green>){<font color = yellow>[usr]<font color = green>}:<font color = white> [html_encode(msg)]"
				worldlog +="[usr.key] worldsays [msg]!"+"<br>"
				WorldLogSave()
			else
				usr<<"You have been muted!"

		Roleplay(msg as text)
			set category = "Communication"
			msg=copytext(msg,1,400)
			if(usr.talk == 1)
				world << "*<font color = blue><tt>[usr] [html_encode(msg)]</tt><font color = white>*"
				worldlog +="[usr.key] emote [msg]!"+"<br>"
				WorldLogSave()
			else
				usr<<"You have been muted!"

		Who()
			set category="Communication"
			var/mob/M
			var/online=0
			for(M in world)
				if(M.key)
					online+=1
			usr << "[online] Players Online:"
			for(M in world)
				if(M.key)
					usr << "{[M.level]}<B><font color=white>Name-</b>[M.name]	<b>Key-</b>[M.key]"


mob
	verb
		drop_gold()
			set category = "Inventory"
			set name = "Drop Zenni"
			var/dropgold = input("How much do you want to drop?","Drop Gold",) as num
			if(dropgold<=0)
				usr << "You have to drop at least 1 zenni!"
				return
			if(dropgold>usr:zenni)
				usr << "You dont have that much zenni to drop."
				return
			else
				var/O = new /obj/goldbag(usr.loc)
				O:zenni = dropgold
				usr.zenni -= dropgold
				usr << "You drop  <B>[dropgold]</b> zenni"
				view(8) << "[usr] drops <b>[dropgold] zenni."
				return

obj/goldbag
	name="Gold Bag"
	icon='random.dmi'
	icon_state="gold"
	verb
		Get()
			set src in oview(0)
			usr << "You get <b>[src.zenni]</b> zenni."
			usr:zenni += src.zenni
			del(src)




mob
	verb
		Finish(mob/M in oview(1))
			set category = "Battle"
			if(usr.safe == 0||usr.safe == 1)
				if(M.ko == 0)
					usr << "<b>He isn't knocked out!"
				if(M.ko == 1)
					usr.random = rand(1,4)
					if(usr.random == 1)
						view(8) << "<b><font color = blue>[usr] picks up [M] by the throat, and snaps his neck."
						M.powerlevel = 0
						M.Die()
						usr.move = 1
						sleep(30)
						usr.move = 1
					if(usr.random == 2)
						view(8) << "<b><font color = blue>[usr] stomps down on [M]'s stomach, killing him."
						M.powerlevel = 0
						M.Die()
						usr.move = 1
						sleep(30)
						usr.move = 1
					if(usr.random == 3)
						view(8) << "<b><font color = blue>[usr] stomps down on [M]'s neck, breaking his neck and killing him.."
						M.powerlevel = 0
						M.Die()
						usr.move = 1
						sleep(30)
						usr.move = 1
					if(usr.random == 4)
						view(8) << "<b><font color = blue>[usr] punches right through [M]'s stomach, killing him!."
						M.powerlevel = 0
						M.Die()
						usr.move = 1
						sleep(30)
						usr.move = 1

mob
	verb
		Block()
			set category="Battle"
			if(usr.icon_state=="sparblock")
				usr.icon_state=""
			else
				usr.icon_state="sparblock"
		AttackMob(mob/M in oview(1))
			set category = "Battle"
			set name = "Attack"
			if(M.npp == 0)
				if(M.ko == 1)
					Attack(M)
				if(M.ko == 0)
					if(usr.ko == 1)
						usr << "<b>Not while you are knocked out."
					if(usr.ko == 0)
						if(usr.safe == 2)
							usr << "<b>You cant attack in here!"
						if(usr.safe == 0||usr.safe==1)
							if(M.safe == 2)
								usr << "<b>They are in a safe area."
							else
								var/defenseoff=0
								if(M.icon_state=="sparblock")
									defenseoff=(M.defense+rand(-10,10))
								if(usr.punchstrength<=defenseoff || usr.kickstrength<=defenseoff)
									usr.random=rand(1,2)
									if(usr.random == 1)
										view(8) << "<font color = blue><i>[usr] punches [M], but misses!"
										flick("sparpunch",usr)
										usr.maxpowerlevel += rand(0,1)

									if(usr.random == 2)
										view(8) << "<font color = blue><i>[usr] kicks [M], but misses!"
										flick("sparkick",usr)
										M.klevel += 1
										usr.maxpowerlevel += rand(0,1)
										M.KO()
								else
									usr.random= rand(1,7)
									if(usr.random == 1)
										view(8) << "<font color = blue><i>[usr] throws a fury of punches at [M]!"
										flick("sparfury",usr)
										M.powerlevel -= (usr.punchstrength+rand(1,5)-defenseoff)
										M.powerlevel = round(M.powerlevel)
										M.plevel += 1
										usr.maxpowerlevel += rand(0,1)
									M.KO()

									if(usr.random == 2)
										view(8) << "<font color = blue><i>[usr] jump-kicks [M]!"
										flick("sparkick",usr)
										M.powerlevel -= (usr.kickstrength+rand(1,5)-defenseoff)
										M.powerlevel = round(M.powerlevel)
										M.klevel += 1
										usr.maxpowerlevel += rand(0,1)
									M.KO()

									if(usr.random == 3)
										view(8) << "<font color = blue><i>[usr] uppercuts [M]!!"
										flick("sparfury",usr)
										M.powerlevel -= (usr.punchstrength+rand(1,5)-defenseoff)
										M.powerlevel = round(M.powerlevel)
										M.plevel += 1
										usr.maxpowerlevel += rand(0,1)
										M.KO()


									if(usr.random == 4)
										view(8) << "<font color = blue><i>[usr] sweeps [M]'s feet!"
										flick("sparkick",usr)
										M.powerlevel -= (usr.kickstrength+rand(1,5)-defenseoff)
										M.powerlevel = round(M.powerlevel)
										M.klevel += 1
										usr.maxpowerlevel += rand(0,1)
										M.KO()


									if(usr.random == 5)
										view(8) << "<font color = blue><i>[usr] jabs [M] in the stomach!"
										flick("sparpunch",usr)
										M.powerlevel -= (usr.punchstrength+rand(1,5)-defenseoff)
										M.powerlevel = round(M.powerlevel)
										M.plevel += 1
										usr.maxpowerlevel += rand(0,1)
										M.KO()

									if(usr.random == 6)
										view(8) << "<font color = blue><i>[usr] staggers and misses [M]!"
										flick("sparpunch",usr)
										usr.maxpowerlevel += rand(0,1)

									if(usr.random == 7)
										view(8) << "<font color = blue><i>[usr] kicks at [M], but misses [M]!"
										flick("sparkick",usr)
										M.klevel += 1
										usr.maxpowerlevel += rand(0,1)
										M.KO()

							if (M.powerlevel<=0)
								M.ko= 1
							if (M.powerlevel>0)
								M.ko= 0

mob
	bubb
		bubbles
			name = "Bubbles the Monkey"
			icon = 'mobs.dmi'
			npc = 2
			icon_state = "bubbles"
mob
	Yamcha
		icon = 'Dragonball icons.dmi'
		npc = 2
		icon_state = "Yamcha2"
		verb
			Learn()
				set src in oview(1)
				set category = "Communication"
				set name = "Learn"
				if(usr.level >= 100)
					if(usr.race == "Earth-sei-jin")
						switch(input("Do you wish to superhuman?", "well", text) in list ("Yes","No"))
							if("Yes")
								usr.contents += new /obj/Human_Transform
					else
						usr << "I cannot teach you."
				else
					usr << "You must be stronger."

mob
	Buu_teacher
		icon = 'kidbuu.dmi'
		npc = 2
		icon_state = "kid rage"
		verb
			Learn()
				set src in oview(1)
				set category = "Communication"
				set name = "Learn"
				if(usr.level >= 100)
					if(usr.race == "Buu")
						switch(input("Do you wish to learn buutrans?", "?", text) in list ("Yes","No"))
							if("Yes")
								usr.contents += new /obj/Buu_Trans
					else
						usr << "I cannot teach you."
				else
					usr << "You must be stronger."

mob
	Demon_Teacher
		icon = 'Janemba.dmi'
		npc = 2
		icon_state = "play"
		verb
			Learn()
				set src in oview(1)
				set category = "Communication"
				set name = "Learn"
				if(usr.level >= 100)
					if(usr.race == "Demon")
						switch(input("Do you wish to learn demontrans?", "well", text) in list ("Yes","No"))
							if("Yes")
								usr.contents += new /obj/Demon_Trans
					else
						usr << "I cannot teach you."
				else
					usr << "You must be stronger."

mob
	Puar
		icon = 'Dragonball icons.dmi'
		npc = 2
		icon_state = "Puar"
		verb
			Talk()
				set category="Communication"
				alert("Hey")
mob
	Insane_Operations_Bouncer
		icon = 'Dragonball icons.dmi'
		npc = 2
		icon_state = "Toma"
		verb
			Talk()
				set category="Communication"
				alert("Welcome to Insane Operations HQ.")
		verb
			Go_To_Overworld()
				set name = "Go to Overworld"
				set category = "Extra"
				set src in oview(1)
				usr.loc=locate(75,75,2)
mob
	kingkai
		name = "King Kai"
		icon = 'mobs.dmi'
		npc = 2
		icon_state = "northkaio"
		bubbles=0
		verb
			Return_To_Earth()
				set name = "Return To Earth"
				set category = "Extra"
				set src in oview(1)
				if(usr.talky == 1||usr.talky==0||usr.talky==null)
					if(usr.maxpowerlevel >= 0)
						usr << "<b>You may now return to earth!"
						usr.loc=locate(75,75,2)
						usr.talky = 0
						usr.overlays -= 'halo.dmi'
						usr.overlays -= /obj/halo
						usr.overlays -= 'halo.dmi'
						usr.overlays -= /obj/halo
						usr.overlays -= 'halo.dmi'
						usr.overlays -= /obj/halo
						usr.dead = 0
					else
						usr << "<b>You need to train to [usr.trainpl] powerlevel."
			Learn()
				set category="Extra"
				set src in oview(1)
				if(usr.level >= 25)
					if(usr.kaiolearn == null)
						usr.contents += new /obj/Kaioken
						usr << "<b>Now I will teach you Kaioken."
						usr.kaiolearn = 1
						usr.kaioken = 0
				else
					usr<<"<b>You need to train more before I can teach you anything"
				if(usr.level >= 50)
					if(usr.spiritlearn == null)
						usr.contents += new /obj/spiritbomb
						usr << "<b>Now I will teach you Spirit Bomb."
						usr.spiritlearn = 1
						usr.kame = 0
				if(usr.level >= 50)
					if(usr.itlearn == null)
						usr.contents += new /obj/it
						usr << "<b>Now I will teach you Instant Transmission."
						usr.itlearn = 1
mob
	janemba
		name = "Janemba"
		icon = 'janemba.dmi'
		npc = 2
		icon_state = ""
		bubbles=0
		verb
			Return_To_Earth()
				set name = "Return To Earth"
				set category = "Extra"
				set src in oview(1)
				if(usr.talky == 1||usr.talky==0||usr.talky==null)
					if(usr.maxpowerlevel >= 0)
						usr << "<b>You may now return to earth!"
						usr.loc=locate(75,75,2)
						usr.talky = 0
						usr.overlays -= 'halo.dmi'
						usr.overlays -= /obj/halo
						usr.overlays -= 'halo.dmi'
						usr.overlays -= /obj/halo
						usr.overlays -= 'halo.dmi'
						usr.overlays -= /obj/halo
						usr.dead = 0
					else
						usr << "<b>You need to train to [usr.maxpowerlevel+100000] powerlevel."


mob
	melp
		Shopkeeper2
			name="Small Shop Keeper"
			icon = 'mobs.dmi'
			icon_state = "shoptwo"
			npc = 2
			powerlevel = 5
			maxpowerlevel = 7
			race = "Human-jin"
			verb
				Buy()
					set src in oview(3)
					set category = "Communication"
					switch(input("Hello! What do you wish to buy?", "Shopkeeper",text) in list ("Orange Gi","Blue Underclothing","Class IV Scouter","Prices","Nothing"))
						if("Orange Gi")
							if(usr.zenni <= 149)
								usr << "<b>You need 150 zenni!"
							if(usr.zenni >= 150)
								usr << "<b>You get a Orange Gi!"
								usr.contents += new /obj/orangegi
								usr.zenni -= 150

						if("Blue Underclothing")
							if(usr.zenni <= 149)
								usr << "<b>You need 150 zenni!"
							if(usr.zenni >= 150)
								usr << "<b>You get a Blue Underclothing!"
								usr.contents += new /obj/blueunder
								usr.zenni -= 150

						if("Class IV Scouter")
							if(usr.zenni <= 9999)
								usr << "<b>You need 10000 zenni!"
							if(usr.zenni >= 10000)
								usr << "<b>You get a ClassIV Scouter!"
								usr.contents += new /obj/yellow_scouter
								usr.zenni -= 10000
						if("Prices")
							usr<<"Item					Price"
							usr<<"Orange Gi				150z"
							usr<<"Blue Underclothinig	150z"
							usr<<"Class IV Scouter		10000z"
		Bartender
			name="Bartender"
			icon = 'mobs.dmi'
			icon_state = "helper"
			npc = 2
			powerlevel = 5
			maxpowerlevel = 7
			race = "Namek"
			verb
				Buy()
					set src in oview(3)
					set category = "Communication"
					switch(input("Hello! What do you wish to buy?", "Shopkeeper",text) in list ("Beer","Nothing"))
						if("Beer")
							if(usr.zenni <= 29999)
								usr << "<b>You need 30000 zenni!"
							if(usr.zenni >= 30000)
								usr << "<b>You get a mug of beer!"
								usr.contents += new /obj/beermug
								usr.zenni -= 30000
mob
	melp
		A16
			name="Android 16"
			icon = '18.dmi'
			icon_state="16"
			npc = 2
			powerlevel = 999999
			maxpowerlevel = 999999
			race = "Android"
			verb
				Buy()
					set src in oview(1)
					set category = "Communication"
					switch(input("Hello! What do you wish to buy?", "Shopkeeper",text) in list ("Android Chip","Prices","Nothing"))
						if("Android Chip")
							if(usr.zenni <= 1000 && usr.race=="Android")
								usr << "<b>You need 1000 zenni!"
							if(usr.zenni >= 1000 && usr.race=="Android")
								usr << "<b>You get a new Power Chip!"
								usr.haschip=1
								usr.chips += 1
								usr.zenni -= 1000
							if(usr.race=="Android")
								usr<<"Here let me install if for you"
							else
								usr<<"This is only for androids"
						if("Prices")
							usr<<"Item			Price"
							usr<<"Android Chip	1000z"


mob
	melp
		Vegito
			icon = 'mobs.dmi'
			icon_state = "vegetto"
			npc = 2
			powerlevel = 999999999
			maxpowerlevel = 999999999
			race = "Sayajin Fusion"
			verb
				Buy()
					set src in oview(3)
					set category = "Communication"
					switch(input("Hello! What do you wish to buy?", "Shopkeeper",text) in list ("Blue Gi","Orange Underclothing","Portarra Earings","Prices","Nothing"))
						if("Blue Gi")
							if(usr.zenni <= 149)
								usr << "<b>You need 150 zenni!"
							if(usr.zenni >= 150)
								usr << "<b>You get a Blue Gi!"
								usr.contents += new /obj/bluegi
								usr.zenni -= 150
						if("Orange Underclothing")
							if(usr.zenni <= 49)
								usr << "<b>You need 50 zenni!"
							if(usr.zenni >= 50)
								usr << "<b>You get a Orange Underclothing!"
								usr.contents += new /obj/orangeunder
								usr.zenni -= 50
						if("Portarra Earings")
							if(usr.zenni <= 49999)
								usr << "<b>You need 50,000 zenni!"
							if(usr.zenni >= 50000)
								usr << "<b>You get Portarra Earings!"
								usr.contents += new /obj/fusion
								usr.zenni -= 50000
						if("Prices")
							usr<<"Item					Price"
							usr<<"Blue Gi				150z"
							usr<<"Orange Underclothing	50z"
							usr<<"Portarra Earings		50000z"

mob
	melp
		Shop_Keeper
			icon = 'mobs.dmi'
			icon_state = "store"
			npc = 2
			powerlevel = 5
			maxpowerlevel = 7
			race = "Icer"
			verb
				Buy()
					set src in oview(3)
					set category = "Communication"
					switch(input("Hello! What do you wish to buy?", "Shopkeeper",text) in list ("Blue Gi","Orange Underclothing","Black Gi","Blue Underclothing","Black Underclothing","Turben","Cape","Namek Gi","White Boots and Gloves","Boxing Gloves","Class I Scouter","Class II Scouter","Class III Scouter", "Senzu Bean","Elite Saiyajin Armor", "Elite Saiyajin Armor (Black)","Elite Saiyajin Armor (Blue)","Royal Saiyajin Armor","Saiyajin Armor","Prices","Nothing"))
						if("Blue Gi")
							if(usr.zenni <= 149)
								usr << "<b>You need 150 zenni!"
							if(usr.zenni >= 150)
								usr << "<b>You get a Blue Gi!"
								usr.contents += new /obj/bluegi
								usr.zenni -= 150
						if("Orange Underclothing")
							if(usr.zenni <= 49)
								usr << "<b>You need 50 zenni!"
							if(usr.zenni >= 50)
								usr << "<b>You get a Orange Underclothing!"
								usr.contents += new /obj/orangeunder
								usr.zenni -= 50
						if("Black Gi")
							if(usr.zenni <= 149)
								usr << "<b>You need 150 zenni!"
							if(usr.zenni >= 150)
								usr << "<b>You get a Black Gi!"
								usr.contents += new /obj/blackgi
								usr.zenni -= 150
						if("Blue Underclothing")
							if(usr.zenni <= 49)
								usr << "<b>You need 50 zenni!"
							if(usr.zenni >= 50)
								usr << "<b>You get a Blue Underclothing!"
								usr.contents += new /obj/blueunder
								usr.zenni -= 50
						if("Black Underclothing")
							if(usr.zenni <= 49)
								usr << "<b>You need 50 zenni!"
							if(usr.zenni >= 50)
								usr << "<b>You get a Black Underclothing!"
								usr.contents += new /obj/blackunder
								usr.zenni -= 50
						if("White Boots and Gloves")
							if(usr.zenni <= 49)
								usr << "<b>You need 50 zenni!"
							if(usr.zenni >= 50)
								usr << "<b>You get White Boots and Gloves!"
								usr.contents += new /obj/bootglove
								usr.zenni -= 50
						if("Boxing Gloves")
							if(usr.zenni <= 99)
								usr << "<b>You need 100 zenni!"
							if(usr.zenni >= 100)
								usr << "<b>You get Boxing Gloves!"
								usr.contents += new /obj/boxingglove
								usr.zenni -= 100
						if("Class I Scouter")
							if(usr.zenni <= 1999)
								usr << "<b>You need 2000 zenni!"
							if(usr.zenni >= 2000)
								usr << "<b>You get Class I Scouter!"
								usr.contents += new /obj/blue_scouter
								usr.zenni -= 2000
						if("Class II Scouter")
							if(usr.zenni <= 3999)
								usr << "<b>You need 4000 zenni!"
							if(usr.zenni >= 4000)
								usr << "<b>You get Class II Scouter!"
								usr.contents += new /obj/red_scouter
								usr.zenni -= 4000
						if("Class III Scouter")
							if(usr.zenni <= 7999)
								usr << "<b>You need 8000 zenni!"
							if(usr.zenni >= 8000)
								usr << "<b>You get Class III Scouter!"
								usr.contents += new /obj/green_scouter
								usr.zenni -= 8000

						if("Turben")
							if(usr.zenni <= 499)
								usr << "<b>You need 500 zenni!"
							if(usr.zenni >= 500)
								usr << "<b>You get a Turben!"
								usr.contents += new /obj/turben
								usr.zenni -= 500

						if("Cape")
							if(usr.zenni <= 499)
								usr << "<b>You need 500 zenni!"
							if(usr.zenni >= 500)
								usr << "<b>You get a Cape!"
								usr.contents += new /obj/cape
								usr.zenni -= 500


						if("Namek Gi")
							if(usr.zenni <= 499)
								usr << "<b>You need 500 zenni!"
							if(usr.zenni >= 500)
								usr << "<b>You get a Namek Gi!"
								usr.contents += new /obj/namekgi
								usr.zenni -= 500
						if("Senzu Bean")
							if(usr.zenni <= 4999)
								usr << "<b>You need 5000 zenni!"
							if(usr.zenni >= 5000)
								usr << "<b>You get a Senzu Bean!"
								usr.contents += new /obj/senzu
								usr.zenni -= 5000
						if("Saiyajin Armor")
							if(usr.zenni < 2000)
								usr << "<b>You need 2000 zenni!"
							if(usr.zenni >= 2000)
								usr << "<b>You get a Saiya-jin Armor!"
								usr.contents += new /obj/saiyanarmor
								usr.zenni -= 2000
						if("Elite Saiyajin Armor")
							if(usr.zenni < 3000)
								usr << "<b>You need 3000 zenni!"
							if(usr.zenni >= 3000)
								usr << "<b>You get a Elite Saiya-jin Armor!"
								usr.contents += new /obj/elitesaiyanarmor
								usr.zenni -= 3000
						if("Royal Saiyajin Armor")
							if(usr.zenni < 4500)
								usr << "<b>You need 4500 zenni!"
							if(usr.zenni >= 4500)
								usr << "<b>You get a Royal Saiya-jin Armor!"
								usr.contents += new /obj/royalsaiyan
								usr.zenni -= 4500
						if("Elite Saiyajin Armor (Blue)")
							if(usr.zenni < 3000)
								usr << "<b>You need 3000 zenni!"
							if(usr.zenni >= 3000)
								usr << "<b>You get a Elite Saiya-jin Armor(blue)!"
								usr.contents += new /obj/blueelite
								usr.zenni -= 3000
						if("Elite Saiyajin Armor (Black)")
							if(usr.zenni < 3000)
								usr << "<b>You need 3000 zenni!"
							if(usr.zenni >= 3000)
								usr << "<b>You get a Elite Saiya-jin Armor(black)!"
								usr.contents += new /obj/blackelite
								usr.zenni -= 3000
						if("Prices")
							usr<<"Item							Price"
							usr<<"Gi							150z"
							usr<<"Underclothing					50z"
							usr<<"White Boots and Gloves		50z"
							usr<<"Boxing Gloves					100z"
							usr<<"Class I Scouter				2000z"
							usr<<"Class II Scouter				4000z"
							usr<<"Class III Scouter				8000z"
							usr<<"Turben						500z"
							usr<<"Cape							500z"
							usr<<"Namek Gi						500z"
							usr<<"Senzu Bean					5000z"
							usr<<"Saiyajin Armor				2000z"
							usr<<"Elite Saiyajin Armor			3000z"
							usr<<"Royal Saiyajin Armor			4500z"


mob
	other
		frieza
			icon = 'ChangeForm4.dmi'
			name = "Master Frieza"
			powerlevel = 100000
			maxpowerlevel = 10000000
			race = "Icer - Form 4"

		tapion
			icon = 'tapion.dmi'
			icon_state = "play"
			powerlevel = 9
			npc = 2
			maxpowerlevel = 9
			race = "Konac-sei-jin"
			name = "Tapion"
		master
			icon = 'mobs.dmi'
			icon_state = "master"
			npc = 2
			name = "Unknown"
			powerlevel = 1
			maxpowerlevel = 1
			name = "The Unknown"
		Kinjin
			icon = 'mobs.dmi'
			icon_state = "kinjin"
			powerlevel = 9
			npc = 2
			maxpowerlevel = 9
			race = "Unknown"
			name = "Kinjin"
			verb
				Decision()
					set src in oview(8)
					set category = "Communication"
					if(usr.alignment == "Good")
						usr << "<b>For being good hearted, you may continue to Snake Way."
						usr.loc=locate(30,60,3)
					if(usr.alignment == "Evil")
						usr << "<b>You evil fiend....you will now GOTO HELL!!!!</b>"
						view(8) << "<b>Kinjin smirks as [usr] falls to hell."
						usr.loc=locate((rand(1,150)),(rand(1,150)),9)

		Dummy
			icon = 'mobs.dmi'
			icon_state = "dummy"
			race = "Dummy (Class I)"
			npc = 2
			name = "Class I Dummy"
			verb
				Train()
					set name = "Train"
					set category = "Training"
					set desc = ".."
					set src in oview(1)
					switch(input("What do you want to train?","Training",text) in list ("Punches","Kicks","Defense","Ki","None"))
						if("Punches")
							if(usr.training == 1)
								usr << "<b>You are currently training. Please select 'None' on the training screen."
							if(usr.training == 0||null)
								usr.training = 1
								usr << "<b>You begin training your punches."
								usr.move = 0
								usr.punchcheck()
						if("Kicks")
							if(usr.training == 1)
								usr << "<b>You are currently training. Please select 'None' on the training screen."
							if(usr.training == 0||null)
								usr.training = 1
								usr.move = 0
								usr << "<b>You begin training your kicks."
								usr.kickcheck()
						if("Defense")
							if(usr.training == 1)
								usr << "<b>You are currently training. Please select 'None' on the training screen."
							if(usr.training == 0||null)
								usr.training = 1
								usr.move = 0
								usr << "<b>You begin training your defense."
								usr.defcheck()
						if("Ki")
							if(usr.training == 1)
								usr << "<b>You are currently training. Please select 'None' on the training screen."
							if(usr.training == 0||null)
								usr.training = 1
								usr.move = 0
								usr << "<b>You begin training your ki."
								usr.kicheck()
						if("None")
							usr.training = 0
							usr << "<b>You stop training."
							usr.move = 1

mob
	proc
		punchcheck()
			if(usr.training == 1)
				flick("sparfury", usr)
				usr.random = rand(1,2)
				if(usr.random == 2)
					usr.exp += 1
					usr.punchstrength += 3
					levelcheck()
				else
					usr.powerlevel += 0
				sleep(15)
				usr.punchcheck()
			if(usr.training == 0)
				usr.powerlevel += 0

			else
				return

mob
	proc
		kickcheck()
			if(usr.training == 1)
				flick("sparkick", usr)
				usr.random = rand(1,2)
				if(usr.random == 2)
					usr.exp += 1
					usr.kickstrength += 3
					levelcheck()
				else
					usr.powerlevel += 0
				sleep(15)
				usr.kickcheck()
			if(usr.training == 0)
				usr.powerlevel += 0

			else
				return
mob
	proc
		defcheck()
			if(usr.training == 1)
				flick("sparblock", usr)
				usr.random = rand(1,2)
				if(usr.random == 2)
					usr.exp += 1
					usr.defense += 3
					levelcheck()
				else
					usr.defense += 0
				sleep(15)
				usr.defcheck()
			if(usr.training == 0)
				usr.defense += 0

			else
				return



mob
	proc
		kicheck()
			if(usr.training == 1)
				flick("sparkifury", usr)
				usr.random = rand(1,2)
				if(usr.random == 2)
					usr.exp += 3
					levelcheck()
				else
					usr.powerlevel += 0
				sleep(15)
				usr.kicheck()
			if(usr.training == 0)
				usr.powerlevel += 0

			else
				return













mob
	other
		Tien
			name = "Tien"
			icon = 'Dragonball icons.dmi'
			icon_state = "Tien"
			race = "Human-jin"
			npc = 2
			powerlevel = 5
			maxpowerlevel = 5
			verb
				Talk()
					set src in oview(1)
					set category = "Communication"
					alert("Greetings, I am Tienshinhan.")
					switch(input("Do you wish to follow the way of 'Tienshinhan'?", "Tienshinhan",text) in list ("Yes","No","Offers"))
						if("Yes")
							usr.master = "Tienshinhan"
						if("Offers")
							alert("You can learn currently: Solar Flare,Dondonpa")

				Learn()
					set src in oview(1)
					set category = "Communication"
					if(usr.master == "Tienshinhan")
						switch(input("Do you wish to learn the technique, 'Solar Flare'?" , "Tienshinhan", text) in list ("Yes","No"))
							if("Yes")
								if(usr.maxpowerlevel < 12000)
									usr << "You need to be a bit stronger."
								if(usr.maxpowerlevel >= 12000)
									usr.contents += new /obj/Tayioken
									alert("Tienshinhan teaches you the way of Solar Flare")
						switch(input("Do you wish to learn the technique, 'Dondonpa'?" , "Tienshinhan", text) in list ("Yes","No"))
							if("Yes")
								if(usr.maxpowerlevel < 25000)
									usr << "You need to be a bit stronger."
								if(usr.maxpowerlevel >= 25000)
									usr.contents += new /obj/DonDonPa
									alert("Tienshinhan teaches you the way of Dondonpa")
					else
						alert("You are not my student!")
mob
	other
		Vegeta
			name = "Vegeta"
			icon = 'vegeta.dmi'
			icon_state="sparfury"
			race = "Saiya-jin Prince"
			npc = 2
			powerlevel = 900000
			maxpowerlevel = 900000
			verb
				Talk()
					set src in oview(1)
					set category = "Communication"
					alert("Whataya want!? Im busy!")
					switch(input("Do you wish to follow the way of 'Vegeta'?", "Vegeta",text) in list ("Yes","No","Offers"))
						if("Yes")
							usr.master = "Vegeta"
						if("Offers")
							alert("You can learn currently: Final Flash,Big Bang Attack")

				Learn()
					set src in oview(1)
					set category = "Communication"
					if(usr.master == "Vegeta")
						switch(input("Do you wish to learn the technique, 'Final Flash'?" , "Vegeta", text) in list ("Yes","No"))
							if("Yes")
								if(usr.level < 25)
									usr << "You need to be a bit stronger."
								if(usr.level >= 25)
									usr.contents += new /obj/FinalFlash
									alert("Vegeta teaches you to use Final Flash")
						switch(input("Do you wish to learn the technique, 'Big Bang Attack'?" , "Vegeta", text) in list ("Yes","No"))
							if("Yes")
								if(usr.level < 50)
									usr << "You need to be a bit stronger."
								if(usr.level >= 50)
									usr.contents += new /obj/BigBang
									alert("Vegeta teaches you the Big bang attack")
					else
						alert("You are not my student!")



		Goku
			name = "Kakarotto"
			powerlevel = 5
			maxpowerlevel = 5
			race = "Saiya-jin"
			icon = 'mobs.dmi'
			npc = 2
			icon_state = "Goku"
			rhair = 40
			ghair = 80
			bhair = 255
			portarra = 1
			verb
				Talk()
					set src in oview(1)
					set category = "Communication"
					alert("Greetings, I am Goku.")
					switch(input("Do you wish to follow the way of 'Goku'?", "Goku",text) in list ("Yes","No","Offers"))
						if("Yes")
							usr.master = "Goku"
						if("Offers")
							alert("You can learn currently: Inner Strength")

				Learn()
					set src in oview(1)
					set category = "Communication"
					if(usr.master == "Goku")
						if(usr.unlock == 1)
							usr << "Your power is already unlocked."
						if(usr.unlock == 0||usr.unlock == null)
							if(usr.maxpowerlevel < 250000)
								usr << "You need to be a bit stronger."
							if(usr.maxpowerlevel >= 250000)
								usr.unlock = 1
								usr.maxpowerlevel = (usr.maxpowerlevel * (rand(1.1,1.3)))
								usr << "You feel your hidden power be unlocked!"


					else
						alert("You are not my student!")



		Roshi
			name = "Master Roshi"
			powerlevel = 5
			maxpowerlevel = 5
			race = "Human"
			icon = 'mobs.dmi'
			npc = 2
			icon_state = "roshi"
			verb
				Learn()
					set src in oview(1)
					set category = "Communication"
					switch(input("Do you wish to learn the technique, 'Kame Hame Ha Wave'?" , "Roshi", text) in list ("Yes","No"))
						if("Yes")
							if(usr.level < 20)
								usr << "You need to be stronger."
							if(usr.level >= 20)
								if(usr.knowledge >= 20)
									usr.contents += new /obj/Kamehameha
									usr.kame = 0
								else
									usr << "<b>You need to have at least 20 knowledge."
		AngelicTeacher
			name = "Angelic Teacher"
			powerlevel = 5
			maxpowerlevel = 5
			race = "Angelic"
			icon = 'male-angle.dmi'
			npc = 2
			icon_state = ""
			verb
				Learn()
					set src in oview(1)
					set category = "Communication"
					switch(input("Do you wish to learn to Transform","Angelic Teacher", text) in list ("Yes","No"))
						if("Yes")
							if(usr.level < 20)
								usr << "You need to be stronger."
							if(usr.level >= 20)
								if(usr.knowledge >= 100&&usr.race=="Angelic")
									usr.contents += new /obj/Angelic_Transform
									usr.kame = 0
								else
									usr << "<b>You are not yet smart enough!"
							else
								usr << "<b>You cannot be taught this!"
		Trunks
			name = "Trunks"
			powerlevel = 5
			maxpowerlevel = 5
			race = "Halfbreed"
			icon = 'trunks.dmi'
			npc = 2
			icon_state = "trunks"
			verb
				Learn()
					set src in oview(1)
					set category = "Communication"
					switch(input("Do you wish to learn the technique, 'Enrage'?" , "Trunks", text) in list ("Yes","No"))
						if("Yes")
							if(usr.level < 25)
								usr << "You need to be stronger."
							if(usr.level >= 25)
								alert("I shall now teach you Enrage.")
								flick("rage", src)
								usr << "<font color = green>{{<font color = white>Trunks<font color = green>}}<font color = white>: You need to focus your ki, and remember the hateful things in the past."
								usr.contents += new /obj/enrage
					switch(input("Do you wish to learn the technique, 'Burning Attack?" , "Trunks", text) in list ("Yes","No"))
						if("Yes")
							if(usr.level < 35)
								usr << "You need to be stronger."
							if(usr.level >= 35)
								alert("I shall now teach you Burning Attack.")
								usr.contents += new /obj/Burning

		Nail
			name = "Nail"
			powerlevel = 5
			maxpowerlevel = 5
			race = "Namek"
			icon = 'Dragonball icons.dmi'
			icon_state = "Nail"
			npc = 2
			icon_state = "Nail"
			verb
				Learn()
					set src in oview(1)
					set category = "Communication"
					set name = "Learn"
					if(usr.level >= 100)
						if(usr.race == "Namek-jin")
							switch(input("Do you wish to learn how to transform?", "fuse", text) in list ("Yes","No"))
								if("Yes")
									usr.contents += new /obj/Namek_Trans
						else
							usr << "I cannot teach you."
					else
						usr << "You must be stronger."

		Namekian1
			name = "Namekian"
			powerlevel = 5
			maxpowerlevel = 5
			race = "Namek"
			icon = 'namek-dark.dmi'
			npc = 2
			icon_state = ""
		Namekian2
			name = "Namekian"
			powerlevel = 5
			maxpowerlevel = 5
			race = "Namek"
			icon = 'namek.dmi'
			npc = 2
			icon_state = ""
		Trunkss
			name = "Trunks"
			powerlevel = 5
			maxpowerlevel = 5
			race = "Halfbreed"
			icon = 'Dragonball icons.dmi'
			npc = 2
			icon_state = "Trunks"
			verb
				Learn()
					set src in oview(1)
					set category = "Communication"
					switch(input("Do you wish to learn the technique, 'Burning Attack?" , "Trunks", text) in list ("Yes","No"))
						if("Yes")
							if(usr.level < 35)
								usr << "You need to be stronger."
							if(usr.level >= 35)
								alert("I shall now teach you Burning Attack.")
								usr.contents += new /obj/Burning


		Krillin
			name = "Krillin"
			powerlevel = 5
			maxpowerlevel = 5
			race = "Human"
			icon = 'mobs.dmi'
			npc = 2
			icon_state = "krillin"
			verb
				Learn()
					set src in oview(1)
					set category = "Communication"
					switch(input("Do you wish to learn the technique, 'Destructo Disk'?" , "Goku", text) in list ("Yes","No"))
						if("Yes")
							if(usr.level < 20)
								usr << "You need to be stronger."
							if(usr.level >= 20)
								usr.contents += new /obj/kienzan
								usr.kame = 0


		Gero
			name = "Gero"
			powerlevel = 5
			maxpowerlevel = 5
			race = "Android"
			icon = 'mobs.dmi'
			npc = 2
			icon_state = "gero"
			verb
				Talk()
					set src in oview(1)
					set category = "Communication"
					alert("Greetings, I am Doctor Gero.")
					switch(input("Do you wish to follow the way of 'Red Ribbon'?", "Gero",text) in list ("Yes","No","Offers"))
						if("Yes")
							if(usr.race == "Android")
								usr.master = "Gero"
							if(usr.race == "Biological Android")
								usr.master = "Gero"
							else
								usr << "You arent an Android."
						if("Offers")
							alert(usr,"Tech. Workings, Ki Absorb, Super Android","Offers")
				Learn()
					set src in oview(1)
					set category = "Communication"
					if(usr.master == "Gero")
						switch(input("Do you wish to learn the technique, 'Tech. Workings'?" , "Gero", text) in list ("Yes","No"))
							if("Yes")
								if(usr.level < 10)
									usr << "Come back when your level 10."
								else
									usr<<"He downloads the knowledge of Tech Working into your system!"
									usr.contents += new /obj/techwork

						switch(input("Do you wish to learn the technique, 'Ki Absorb'?" , "Gero", text) in list ("Yes","No"))
							if("Yes")
								if(usr.level < 35)
									usr << "Come back when your level 35."
								else
									usr<<"He installs Ki Absorbing compontents!"
									usr.contents += new /obj/kiabsorb

						switch(input("Do you wish to undergo an upgrade?, 'Super Android'?" , "Gero", text) in list ("Yes","No"))
							if("Yes")
								if(usr.level < 50)
									usr << "Come back when your level 50."
								else
									if(usr.chips == 10)
										usr<<"He upgrades your systems so you can transform!"
										usr.contents += new /obj/Android_Transform
									else
										alert("You do not have enough Chips")
					else
						alert("You are not my student!")

mob
	monsters
		saibaman
			powerlevel = 1200
			maxpowerlevel = 1200
			dead = 0
			icon = 'saiba.dmi'
			ko = 0
			safe = 0
			move = 1
			punchstrength = 5
			race = "Saibaman"
			state = "Normal"
mob
	monsters
		Clone
			powerlevel = 5
			maxpowerlevel = 5
			dead = 0
			icon = 'saiba.dmi'
			ko = 0
			safe = 0
			move = 1
			punchstrength = 5
			race = "Clone"
			state = "Clone"
mob
	monsters
		Raditz
			powerlevel = 14000
			maxpowerlevel = 14000
			dead = 0
			icon = 'raditzsagamobs.dmi'
			icon_state = "raditz"
			ko = 0
			safe = 0
			ssj = 0
			move = 1
			punchstrength = 32
			race = "Saiya-jin (NPC)"
			state = "Normal"
mob
	monsters
		Vegeta
			powerlevel = 1250000
			maxpowerlevel = 1250000
			dead = 0
			icon = 'vegeta.dmi'
			icon_state = ""
			ko = 0
			safe = 0
			ssj = 0
			move = 1
			punchstrength = 125
			race = "Vegeta (NPC)"
			state = "Normal"
mob
	monsters
		Sin_shenron
			powerlevel = 95000000
			maxpowerlevel = 95000000
			dead = 0
			icon = 'sin shenron.dmi'
			icon_state = "Normal"
			ko = 0
			safe = 0
			ssj = 0
			move = 1
			punchstrength = 100000
			race = "Dragon"
			state = "Normal"
mob
	monsters
		Omega_shenron
			powerlevel = 950000000
			maxpowerlevel = 950000000
			dead = 0
			icon = 'sin shenron.dmi'
			icon_state = "Omega"
			ko = 0
			safe = 0
			ssj = 0
			move = 1
			punchstrength = 950000000
			kickstrength = 950000000
			defense = 950000000
			race = "Dragon"
			state = "Normal"
mob
	monsters
		Buu
			powerlevel = 400000000
			maxpowerlevel = 400000000
			dead = 0
			icon = 'Buu.dmi'
			ko = 0
			safe = 0
			move = 1
			punchstrength = 200000
			race = "Buu"
			state = ""
mob
	monsters
		Perfect_Cell
			powerlevel = 150000000
			maxpowerlevel = 150000000
			dead = 0
			icon = 'Cell2.dmi'
			ko = 0
			safe = 0
			move = 1
			punchstrength = 150000
			race = "Cell"
			state = ""
mob
	monsters
		Master_Freiza
			powerlevel = 1000000000
			maxpowerlevel = 1000000000
			dead = 0
			icon = 'Frieza.dmi'
			icon_state = ""
			ko = 0
			safe = 0
			move = 1
			punchstrength = 1250
			race = "Icer"
			state = ""
mob
	monsters
		Temple_Guard
			powerlevel = 9999999999999999999999999999999999999999999999
			maxpowerlevel = 9999999999999999999999999999999999999999999999
			dead = 0
			move = 0
			icon = 'New Icons.dmi'
			icon_state = "Temple Guard"
			ko = 0
			safe = 0
			punchstrength = 9999999999999999999999999999999999999999999999
			race = "Combat Unit"
			state = ""
mob
	other
		drbriefs
			name = "Dr. Briefs"
			npc = 2
			icon = 'mobs.dmi'
			icon_state = "briefs"
			verb
				Learn()
					set src in oview(1)
					set name = "Learn"
					set category = "Communication"
					if(usr.level >= 30)
						if(usr.race == "Earth-sei-jin"||usr.race == "Android"||usr.race == "Biological Android"||usr.race == "Namek-sei-jin")
							switch(input("Do you wish to learn Create?", "Create", text) in list ("Yes","No"))
								if("Yes")
									usr.contents += new /obj/Create
						else
							usr << "I cannot teach you."
					else
						usr << "You must be stronger."





mob
	ElderKaioshin
		icon = 'mobs.dmi'
		icon_state = "elderkaioshin"
		npc = 2
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				switch(input("Do you wish to become Mystic? you can still became Super Saiyan.") in list ("Yes","No"))
					if("Yes")
						if(usr.race == "Halfbreed"||usr.race == "Saiya-jin")
							usr.contents += new /obj/Mystic
						else
							alert("I cannot teach you.")
mob
	Kami
		name = "Kami"
		icon = 'dragonball icons.dmi'
		icon_state = "Kami2"
		race = "Namek"
		npc = 2
		powerlevel = 15000
		maxpowerlevel = 15000
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Greetings, let me heal you.")
				usr.powerlevel=usr.maxpowerlevel
mob
	Dende
		name = "Dende"
		icon = '18.dmi'
		icon_state = "dende"
		race = "Namek"
		npc = 2
		powerlevel = 15000
		maxpowerlevel = 15000
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Greetings, let me heal you.")
				usr.powerlevel=usr.maxpowerlevel

	Popo
		name = "Mr.Popo"
		icon = 'mobs.dmi'
		icon_state = "popo1"
		race = "Genie"
		npc = 2
		powerlevel = 15000
		maxpowerlevel = 15000
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Hello.")

mob
	Chozou
		name = "Chozou"
		icon = 'Dragonball icons.dmi'
		icon_state = "Chozou"
		race = "Unknown"
		npc = 2
		powerlevel = 15000
		maxpowerlevel = 15000
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Greetings.")
mob
	Android18

		name = "18"
		icon = '18.dmi'
		icon_state = "18"
		race = "Android"
		npc = 2
		powerlevel = 15000
		maxpowerlevel = 15000
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("What do you want?")
mob
	Android17

		name = "17"
		icon = '18.dmi'
		icon_state = "17"
		race = "Android"
		npc = 2
		powerlevel = 15000
		maxpowerlevel = 15000
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("...")
mob
	Bailiff
		name = "Bailiff"
		icon = 'New Icons.dmi'
		icon_state = "Cop"
		race = "Guard"
		powerlevel = 1500000000000000000000
		maxpowerlevel = 1500000000000000000000
		punchstrength = 1500000000000000000000
		defense = 1500000000000000000000
mob
	Chichi
		name = "Chichi"
		icon = 'Dragonball icons.dmi'
		icon_state = "ChiChi"
		race = "Human"
		npc = 2
		powerlevel = 15000
		maxpowerlevel = 15000
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Supper is almost ready.")
mob
	Hercule
		name = "Hercule"
		icon = 'Dragonball icons.dmi'
		icon_state = "Hercule"
		race = "Human"
		npc = 2
		powerlevel = 1
		maxpowerlevel = 1
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				var/randommonkey=rand(1,2)
				if(randommonkey==1)
					alert("Heh, hows it going small fry","Hercule")
				else
					alert("Welcome to my Gym, maybe someday you can be as strong as me!","Hercule")
					alert("*Heh, yea right*","Hercule")

mob
	Piccolo
		name = "Piccolo"
		icon = 'mobs.dmi'
		icon_state="piccolofloat"
		race = "Namek"
		npc = 2
		powerlevel = 15000
		maxpowerlevel = 15000
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Greetings, I am Piccolo.")
				switch(input("Do you wish to follow the way of 'Piccolo'?", "Piccolo",text) in list ("Yes","No","Offers"))
					if("Yes")
						usr.master = "piccolo"
					if("Offers")
						alert("You can learn currently: Special Beam Cannon")

			Learn()
				set src in oview(1)
				set category = "Communication"
				if(usr.master == "piccolo")
					switch(input("Do you wish to learn the technique, 'Special Beam Cannon'?" , "Special Beam Cannon", text) in list ("Yes","No"))
						if("Yes")
							if(usr.level < 25)
								usr << "You need to be a bit stronger."
							if(usr.level >= 25)
								usr.contents += new /obj/SpecialBeamCannon
								alert("You learn Special Beam Cannon")
				else
					alert("You are not my student!")
mob
	Gotenks
		name = "Gotenks"
		icon = 'Dragonball icons.dmi'
		icon_state = "Gotenks"
		race = "Fusion"
		npc = 2
		powerlevel = 15000
		maxpowerlevel = 15000
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Greetings, I am Gotenks.")
				switch(input("Do you wish to follow the way of 'gotenks'?", "gotenks",text) in list ("Yes","No","Offers"))
					if("Yes")
						usr.master = "gotenks"
					if("Offers")
						alert("You can learn currently: Galactic Donut")

			Learn()
				set src in oview(1)
				set category = "Communication"
				if(usr.master == "gotenks")
					switch(input("Do you wish to learn the technique, 'Galactic Donut'?" , "Gotenks", text) in list ("Yes","No"))
						if("Yes")
							if(usr.level < 200)
								usr << "You need to be a bit stronger."
							if(usr.level >= 200)
								usr.contents += new /obj/GalacticDonut
								alert("You learn Galactic Donut")
				else
					alert("You are not my student!")

mob
	Gohan
		name = "Gohan"
		icon = 'mobs.dmi'
		icon_state = "gohan"
		race = "Halfbreed"
		npc = 2
		powerlevel = 18000
		maxpowerlevel = 18000
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Greetings, I am Gohan.")
				switch(input("Do you wish to follow the way of 'Gohan'?", "Gohan",text) in list ("Yes","No","Offers"))
					if("Yes")
						usr.master = "Gohan"
					if("Offers")
						alert("You can learn currently: Zanzoken,Masenko")

			Learn()
				set src in oview(1)
				set category = "Communication"
				if(usr.master == "Gohan")
					switch(input("Do you wish to learn the technique, 'Zanzoken'?" , "Gohan", text) in list ("Yes","No"))
						if("Yes")
							if(usr.level < 70)
								usr << "You need to be a bit stronger."
							if(usr.level >= 70)
								usr.contents += new /obj/Zanzoken
								alert("You learn Zanzoken")
					switch(input("Do you wish to learn the technique, 'Masenko'?" , "Gohan", text) in list ("Yes","No"))
						if("Yes")
							if(usr.level < 90)
								usr << "You need to be a bit stronger."
							if(usr.level >= 90)
								usr.contents += new /obj/Masenko
								alert("You learn Masenko")
				else
					alert("You are not my student!")

mob
	Barber
		icon = 'mobs.dmi'
		icon_state="barber"
		npc = 2
		verb
			Talk()
				set src in oview(1)
				set category ="Communication"
				switch(input("Do you want to get your Hair Cut?", text) in list ("Yes","No"))
					if ("Yes")

						switch(input("What hair style do you want?", "Customization", text) in list ("Long","Spikey","Short","Goku","Vegeta","Bald","Gohan"))
							if("Bald")
								usr.overlays = 0
								if (usr.Munlock==1)
									usr.overlays += 'majin.dmi'

								switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
									if("None")
										..()
									if("Goatee")
										usr.overlays += 'black_goatee.dmi'
										..()
									if("Goat")
										usr.overlays += 'black_goat.dmi'
										..()
									if("Mustache")
										usr.overlays += 'black_mustache.dmi'
										..()
								usr.hair = "Bald"
							if("Spikey")
								usr.overlays = 0
								switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
									if("None")
										..()
									if("Goatee")
										usr.overlays += 'black_goatee.dmi'
										..()
									if("Goat")
										usr.overlays += 'black_goat.dmi'
										..()
									if("Mustache")
										usr.overlays += 'black_mustache.dmi'
										..()
								usr.hair = "Spikey"
								var/hairred = input("How much red do you want to put into your hair?") as num
								var/hairblue = input("How much blue do you want to put into your hair?") as num
								var/hairgreen = input("How much green do you want to put into your hair?") as num
								var/hairover = 'hair_black_spikey.dmi'
								hairover += rgb(hairred,hairgreen,hairblue)
								usr.rhair = hairred
								usr.ghair = hairgreen
								usr.bhair = hairblue
								usr.overlays += hairover
								if (usr.Munlock==1)
									usr.overlays += 'majin.dmi'
							if("Short")
								usr.overlays = 0
								switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
									if("None")
										..()
									if("Goatee")
										usr.overlays += 'black_goatee.dmi'
										..()
									if("Goat")
										usr.overlays += 'black_goat.dmi'
										..()
									if("Mustache")
										usr.overlays += 'black_mustache.dmi'
										..()
								usr.hair = "Short"
								var/hairred = input("How much red do you want to put into your hair?") as num
								var/hairblue = input("How much blue do you want to put into your hair?") as num
								var/hairgreen = input("How much green do you want to put into your hair?") as num
								var/hairover = 'hair_black_short.dmi'
								hairover += rgb(hairred,hairgreen,hairblue)
								usr.rhair = hairred
								usr.ghair = hairgreen
								usr.bhair = hairblue
								usr.overlays += hairover
								if (usr.Munlock==1)
									usr.overlays += 'majin.dmi'




							if("Gohan")
								usr.overlays = 0
								switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
									if("None")
										..()
									if("Goatee")
										usr.overlays += 'black_goatee.dmi'
										..()
									if("Goat")
										usr.overlays += 'black_goat.dmi'
										..()
									if("Mustache")
										usr.overlays += 'black_mustache.dmi'
										..()
								usr.hair = "Gohan"
								var/hairred = input("How much red do you want to put into your hair?") as num
								var/hairblue = input("How much blue do you want to put into your hair?") as num
								var/hairgreen = input("How much green do you want to put into your hair?") as num
								var/hairover = 'hair_Gohan.dmi'
								hairover += rgb(hairred,hairgreen,hairblue)
								usr.rhair = hairred
								usr.ghair = hairgreen
								usr.bhair = hairblue
								usr.overlays += hairover
								if (usr.Munlock==1)
									usr.overlays += 'majin.dmi'


							if("Long")
								usr.overlays = 0
								switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
									if("None")
										..()
									if("Goatee")
										usr.overlays += 'black_goatee.dmi'
										..()
									if("Goat")
										usr.overlays += 'black_goat.dmi'
										..()
									if("Mustache")
										usr.overlays += 'black_mustache.dmi'
										..()
								usr.hair = "long"
								var/hairred = input("How much red do you want to put into your hair?") as num
								var/hairblue = input("How much blue do you want to put into your hair?") as num
								var/hairgreen = input("How much green do you want to put into your hair?") as num
								var/hairover = 'hair_black_long.dmi'
								hairover += rgb(hairred,hairgreen,hairblue)
								usr.rhair = hairred
								usr.ghair = hairgreen
								usr.bhair = hairblue
								usr.overlays += hairover
								if (usr.Munlock==1)
									usr.overlays += 'majin.dmi'

							if("Vegeta")
								usr.overlays = 0
								switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
									if("None")
										..()
									if("Goatee")
										usr.overlays += 'black_goatee.dmi'
										..()
									if("Goat")
										usr.overlays += 'black_goat.dmi'
										..()
									if("Mustache")
										usr.overlays += 'black_mustache.dmi'
										..()
								usr.hair = "Vegeta"
								var/hairred = input("How much red do you want to put into your hair?") as num
								var/hairblue = input("How much blue do you want to put into your hair?") as num
								var/hairgreen = input("How much green do you want to put into your hair?") as num
								var/hairover = 'hair_vegeta.dmi'
								hairover += rgb(hairred,hairgreen,hairblue)
								usr.rhair = hairred
								usr.ghair = hairgreen
								usr.bhair = hairblue
								usr.overlays += hairover
								if (usr.Munlock==1)
									usr.overlays += 'majin.dmi'
							if("Goku")
								usr.overlays = 0
								switch(input("What kind of facial hair do you want?", "Customization", text) in list ("None","Goatee","Goat", "Mustache"))
									if("None")
										..()
									if("Goatee")
										usr.overlays += 'black_goatee.dmi'
										..()
									if("Goat")
										usr.overlays += 'black_goat.dmi'
										..()
									if("Mustache")
										usr.overlays += 'black_mustache.dmi'
										..()
								usr.hair = "Goku"
								var/hairred = input("How much red do you want to put into your hair?") as num
								var/hairblue = input("How much blue do you want to put into your hair?") as num
								var/hairgreen = input("How much green do you want to put into your hair?") as num
								var/hairover = 'hair_goku.dmi'
								hairover += rgb(hairred,hairgreen,hairblue)
								usr.rhair = hairred
								usr.ghair = hairgreen
								usr.bhair = hairblue
								usr.overlays += hairover
								if (usr.Munlock==1)
									usr.overlays += 'majin.dmi'



mob
	ZSword
		icon = 'Zsword.dmi'
		npc = 2
		verb
			Pull()
				set src in oview(1)
				set category = "Pull"
				if(usr.powerlevel>=3000000)
					usr<< "You've pulled the Z sword out!"
					usr.loc=locate(13,96,7)
				else
					usr<< "You're not strong enough"


mob
	gohan
		icon = 'mobs.dmi'
		icon_state = "gohan"
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("'Sup kid. How you livin'?")
mob
	Oolong
		icon = 'dragonball icons.dmi'
		icon_state = "Oolong"
		move = 1
		npc = 2
		verb
			Talk()
				set src in oview(1)
				set category = "Communication"
				alert("Hello. I like porn.")
		New()
			wander()
		proc/wander()
			set background=1
			while(src)
				walk_rand(src,rand(5,15))
				sleep(20)
mob
	Kid
		icon = 'mobs.dmi'
		icon_state = "newbie"
		move = 0
		npc = 2
		verb
			Talk()
				set src in oview(2)
				set category = "Communication"
				alert("Man, I wish I could fly, so I could get off this stupid island and see the world!")
		New()
			wander()
		proc/wander()
			set background=1
			while(src)
				walk_rand(src,rand(5,15))
				sleep(10)
mob
	Space_Pod_To_Namek
		icon = 'raditzsagaturfs.dmi'
		icon_state = "pod"
		npc = 2
		verb
			Go_to_Namek()
				set src in oview(1)
				set category = "Extra"
				switch(input("Would you like to go to Namek?", "Space Pod", text) in list ("Yes","No"))
					if("Yes")
						if(usr.zenni < 50000)
							usr << "<B>This costs 50000 zenni!"
						if(usr.zenni >= 50000)
							usr.icon_state = ""
							usr.density = 1
							usr.zenni -= 50000
							usr << "Okay! You may enter!"
							usr.loc=locate(44,64,5)
							sleep(500)
							usr.loc=locate(75,115,8)
mob
	Space_Pod_To_Earth
		icon = 'raditzsagaturfs.dmi'
		icon_state = "pod"
		npc = 2
		verb
			Go_to_Earth()
				set src in oview(1)
				set category = "Extra"
				usr.loc=locate(75,64,5)
				sleep(500)
				usr.loc=locate((rand(1,150)),(rand(1,150)),2)
mob
	kaioshin
		icon = 'mobs.dmi'
		icon_state = "kaioshin"
		name = "Kaio-shin"
		npc = 2
		verb
			Return_To_North_Kaios()
				set name = "Return to North Kaio's Planet"
				set category = "Extra"
				set src in oview(1)
				usr.loc=locate(42,8,1)


			Return_To_Earth()
				set name = "Return To Earth"
				set category = "Extra"
				set src in oview(1)
				if(usr.talky == 0||usr.talk == null)
					usr << "<b>Talk to me, first."
				if(usr.talky == 1)
					if(usr.maxpowerlevel >= usr.trainpl)
						usr << "<b>You may now return to earth!"
						if(usr.powerlevel >= 25000)
							if(usr.kaiolearn == null)
								usr.contents += new /obj/Kaioken
								usr << "<b>Before you leave, I will teach you Kaioken."
								usr.kaiolearn = 1
								usr.kaioken = 0
						if(usr.powerlevel >= 25000)
							if(usr.spiritlearn == null)
								usr.contents += new /obj/spiritbomb
								usr << "<b>Before you leave, I will teach you Spirit Bomb."
								usr.spiritlearn = 1
								usr.kame = 0
						if(usr.powerlevel >= 15000)
							if(usr.itlearn == null)
								usr.contents += new /obj/it
								usr << "<b>Before you leave, I will teach you Instant Transmission."
							usr.itlearn = 1
						usr.loc=locate(75,75,2)
						usr.talky = 0
						usr.overlays -= 'halo.dmi'
						usr.overlays -= /obj/halo
						usr.overlays -= 'halo.dmi'
						usr.overlays -= /obj/halo
						usr.overlays -= 'halo.dmi'
						usr.overlays -= /obj/halo
						usr.dead = 0
					else
						usr << "<b>You need to train to [usr.trainpl] powerlevel."

mob
	other
		Babidi
			name = "Babidi"
			icon = 'Dragonball Icons.dmi'
			icon_state = "Babidi"
			race = "Majin"
			npc = 2
			verb
				Talk()
					set src in oview(1)
					set category = "Commands"
					alert(".I sense much evil in you..")
					switch(input("Do you wish to follow the way of 'The Majin'?", "Majin",text) in list ("Yes","No","Offers"))
						if("Yes")
							usr.master = "Death"
						if("Offers")
							alert("You can currently learn: Majin")
				Learn()
					set src in oview(1)
					set category = "Commands"
					if(usr.master == "Death")
						if(usr.Munlock == 1)
							usr << "You are already a Majin'."
						if(usr.Munlock == 0||usr.Munlock == null)
							if(usr.maxpowerlevel < 1000000)
								usr << "You need to be a bit stronger."
							if(usr.maxpowerlevel >= 1000000)
								usr.overlays += 'elec.dmi'
								usr.overlays += 'Majin.dmi'
								usr.maxpowerlevel = (usr.maxpowerlevel * (rand(1.1,1.3)))
								usr.Munlock = 1
								usr << "You are now becoming Majin!"
					else
						alert("You are not my student!")

mob
	bubb
		x
			name = "X"
			icon = 'mobs.dmi'
			npc = 2
			icon_state = "x"
			verb
				Talk()
					set src in oview(1)
					set category = "Commands"
					alert ("Ugh.....Can't you see we're busy?! Ahh, go away!!")
	bubb
		spike
			name = "Spike"
			icon = 'mobs.dmi'
			npc = 2
			icon_state = "spike"
			verb
				Talk()
					set src in oview(1)
					set category = "Commands"
					alert("...I will kill him")
mob
	bubb
		x2
			name = "X"
			icon = 'mobs.dmi'
			npc = 2
			icon_state = "x2"
			verb
				Talk()
					set src in oview(1)
					set category = "Commands"
					alert ("Ugh.....Can't you see we're busy?! Ahh, go away!!")
	bubb
		spike2
			name = "Spike"
			icon = 'mobs.dmi'
			npc = 2
			icon_state = "spike2"
			verb
				Talk()
					set src in oview(1)
					set category = "Commands"
					alert("...I will kill him")
mob
	monsters
		BMan
			powerlevel = 1000
			maxpowerlevel = 1000
			dead = 0
			icon = 'bman.dmi'
			ko = 0
			safe = 0
			punchstrength = 25
			race = "Monster"
			state = ""
mob
	HelperThree
		icon = 'mobs.dmi'
		icon_state = "helper"
		name = "Helper"
		npc = 2
		verb
			Go_To_Overworld()
				set name = "Go to Overworld"
				set category = "Extra"
				set src in oview(1)
				usr.safe = 0
				usr.loc=locate(75,75,2)
mob
	Helper
		icon = 'mobs.dmi'
		icon_state = "store"
		name = "Helper"
		npc = 2
		verb
			Side_Select()
				set name = "Choose Alignment"
				set category = "Extra"
				set src in oview(1)
				usr.sideselect()

mob
	HelperTwo
		icon = 'mobs.dmi'
		icon_state = "helper one"
		name = "Helper"
		npc = 2
		verb
			Side_Select()
				set name = "Talk"
				set category = "Extra"
				set src in oview(1)
				usr.contents += new /obj/blackgi
				usr.zenni += 3000
				alert ("Helper hands you some zenni and a black gi.")
mob
	PrisonerOne
		icon = 'furniture.dmi'
		icon_state = "chained1"
		name = "Tim"
		npc = 2
		verb
			Talk()
				set name = "Talk"
				set category = "Communication"
				set src in oview(1)
				alert ("Help.....me......")
mob
	PrisonerTwo
		icon = 'furniture.dmi'
		icon_state = "chained2"
		name = "Bob"
		npc = 2
		verb
			Talk()
				set name = "Talk"
				set category = "Communication"
				set src in oview(1)
				alert  ("Kill.....me......")
mob
	PrisonerThree
		icon = 'furniture.dmi'
		icon_state = "chained3"
		name = "Dennis"
		npc = 2
		verb
			Talk()
				set name = "Talk"
				set category = "Communication"
				set src in oview(1)
				alert ("Finish.....me......")
mob
	Farmer
		icon = 'civilians.dmi'
		icon_state = "farmerjohn"
		name = "Farmer John"
		npc = 2
		verb
			Talk()
				set name = "Talk"
				set category = "Communication"
				set src in oview(1)
				alert ("Well, hello there.")
mob
	Farmerswife
		icon = 'civilians.dmi'
		icon_state = "farmerswife"
		name = "Farmer Wilma"
		npc = 2
		verb
			Talk()
				set name = "Talk"
				set category = "Communication"
				set src in oview(1)
				alert ("Hi")
mob
	Seagull
		icon = 'New Icons.dmi'
		icon_state = "Seagull"
		name = "Seagull"
		npc = 2
		move = 1
		density = 0
		verb
			Talk()
				set name = "Talk"
				set category = "Communication"
				set src in oview(1)
				alert ("Ca Caw!")
		New()
			wander()
		proc/wander()
			set background=1
			while(src)
				walk_rand(src,rand(1,1))
				sleep(30)
mob
	Civilian_1
		icon = 'New Icons.dmi'
		icon_state = "Civilian 1"
		name = "Tom"
		npc = 2
		verb
			Talk()
				set name = "Talk"
				set category = "Communication"
				set src in oview(1)
				alert ("Hi, how's it goin'?")
mob
	Civilian_2
		icon = 'New Icons.dmi'
		icon_state = "Civilian 2"
		name = "Betty"
		npc = 2
		verb
			Talk()
				set name = "Talk"
				set category = "Communication"
				set src in oview(1)
				alert ("Hello, how are you?")
mob
	Civilian_3
		icon = 'New Icons.dmi'
		icon_state = "Civilian 3"
		npc = 2
		name = "Old Man"
		verb
			Talk()
				set name = "Talk"
				set category = "Communication"
				set src in oview(1)
				alert ("Hi")
mob
	Civilian_4
		icon = 'New Icons.dmi'
		icon_state = "Civilian 4"
		name = "Old Woman"
		npc = 2
		verb
			Talk()
				set name = "Talk"
				set category = "Communication"
				set src in oview(1)
				alert ("Hi")
mob
	Businessman
		icon = 'New Icons.dmi'
		icon_state = "Businessman"
		name = "Adam"
		npc = 2
		verb
			Talk()
				set name = "Talk"
				set category = "Communication"
				set src in oview(1)
				alert ("Excuse me, I'm very busy.")
		New()
			wander()
		proc/wander()
			set background=1
			while(src)
				walk_rand(src,rand(1,1))
				sleep(200)

	Cop
		icon = 'New Icons.dmi'
		icon_state = "Cop"
		name = "Officer Bill"
		npc = 2
		verb
			Talk()
				set src in oview(1)
				set category ="Communication"
				switch(input("Is there something you need help with?", text) in list ("Yes","No"))
					if ("Yes")
						switch(input("What do you need fixed?", "Help Me!", text) in list ("I can't move","I can't use ki","Enrage is stuck","My icon is 'broken'"))
							if("I can't move")
								usr.move = 1
							if("I can't use ki blasts")
								usr.kame = 0
							if("Enrage is stuck")
								usr.entime = 0
								usr.ptime = 0
							if("My icon is 'broken'")
								usr.icon = usr.oicon
					else
						return
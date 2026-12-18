turf
	rajinsdoor// The name of the turf
		icon = 'Door.dmi'
		icon_state = ""
		density = 1
		opacity = 1
		verb
			Open()
				set src in oview(1)
				if(usr.key == "Rajin_707")
					flick("opening",src)
					density = 0
					icon_state = "open"
					sleep(40)
					density = 0
					flick("closing",src)
					density = 1
					icon_state = ""
					density = 1
				else
					alert("What do you think you are doing? Trying to sneak into my room are ya?! Well too bad! Maybe if you ask me nicely I'll think about letting you in.")

obj
	xerosdoor// The name of the turf
		icon = 'Door.dmi' // Which icon file to open
		icon_state = ""  // Which icon state to call
		density = 1
		opacity = 1
		verb
			Open()
				set src in oview(1)
				if(usr.key == "XeroKazama")
					flick("opening",src)
					density = 0
					icon_state = "open"
					sleep(40)
					density = 0
					flick("closing",src)
					density = 1
					icon_state = ""
					density = 1
				else
					alert("What do you think you are doing? Trying to sneak into my room are ya?! Well too bad! Maybe if you ask me nicely I'll think about letting you in.")

obj
	xerosdoor2// The name of the turf
		icon = 'Door.dmi' // Which icon file to open
		icon_state = "2"  // Which icon state to call
		density = 1
		opacity = 1
		verb
			Open()
				set src in oview(1)
				if(usr.key == "Rajin_707")
					flick("opening",src)
					density = 0
					icon_state = "open"
					sleep(40)
					density = 0
					flick("closing",src)
					density = 1
					icon_state = ""
					density = 1
				else
					alert("What do you think you are doing? Trying to sneak into my room are ya?! Well too bad! Maybe if you ask me nicely I'll think about letting you in.")

obj
	warriorsdoor// The name of the turf
		icon = 'Door.dmi' // Which icon file to open
		icon_state = "2"  // Which icon state to call
		density = 1
		opacity = 1
		verb
			Open()
				set src in oview(1)
				if(usr.key == "Fear2every1")
					flick("opening",src)
					density = 0
					icon_state = "open"
					sleep(40)
					density = 0
					flick("closing",src)
					density = 1
					icon_state = ""
					density = 1
				else
					alert("What do you think you are doing? Trying to sneak into my room are ya?! Well too bad! Maybe if you ask me nicely I'll think about letting you in.")

turf
	statueT// The name of the turf
		icon = 'Rajin Custom.dmi' // Which icon file to open
		icon_state = "top"  // Which icon state to call
		density = 1
		opacity = 0


	statueB// The name of the turf
		icon = 'Rajin Custom.dmi' // Which icon file to open
		icon_state = "bot"  // Which icon state to call
		density = 1
		opacity = 0


	chairbottom// The name of the turf
		icon = 'Chair.dmi' // Which icon file to open
		icon_state = ""  // Which icon state to call
		density = 0
		opacity = 0


	chairtop// The name of the turf
		icon = 'Chair.dmi' // Which icon file to open
		icon_state = "top"  // Which icon state to call
		density = 0
		opacity = 0


	WhirlPool// The name of the turf
		icon = 'Whirlpool.dmi' // Which icon file to open
		icon_state = ""  // Which icon state to call
		density = 1
		opacity = 0


	Doorway1// The name of the turf
		icon = 'Devils Doorway.dmi' // Which icon file to open
		icon_state = "1"  // Which icon state to call
		density = 0
		opacity = 0


	Doorway2// The name of the turf
		icon = 'Devils Doorway.dmi' // Which icon file to open
		icon_state = "2"  // Which icon state to call
		density = 0
		opacity = 0


	Doorway3// The name of the turf
		icon = 'Devils Doorway.dmi' // Which icon file to open
		icon_state = "3"  // Which icon state to call
		density = 0
		opacity = 0


	Doorway4// The name of the turf
		icon = 'Devils Doorway.dmi' // Which icon file to open
		icon_state = "4"  // Which icon state to call
		density = 0
		opacity = 0


	Doorway5// The name of the turf
		icon = 'Devils Doorway.dmi' // Which icon file to open
		icon_state = "5"  // Which icon state to call
		density = 0
		opacity = 0


	Doorway6// The name of the turf
		icon = 'Devils Doorway.dmi' // Which icon file to open
		icon_state = "6"  // Which icon state to call
		density = 0
		opacity = 0


	Doorway7// The name of the turf
		icon = 'Devils Doorway.dmi' // Which icon file to open
		icon_state = "7"  // Which icon state to call
		density = 1
		opacity = 0


	Doorway8// The name of the turf
		icon = 'Devils Doorway.dmi' // Which icon file to open
		icon_state = "8"  // Which icon state to call
		density = 1
		opacity = 0

	Doorway9// The name of the turf
		icon = 'Devils Doorway.dmi' // Which icon file to open
		icon_state = "9"  // Which icon state to call
		density = 1
		opacity = 0


	Doorway10// The name of the turf
		icon = 'Devils Doorway.dmi' // Which icon file to open
		icon_state = "10"  // Which icon state to call
		density = 1
		opacity = 0


	Doorway11// The name of the turf
		icon = 'Devils Doorway.dmi' // Which icon file to open
		icon_state = "11"  // Which icon state to call
		density = 1
		opacity = 0


	Doorway12// The name of the turf
		icon = 'Devils Doorway.dmi' // Which icon file to open
		icon_state = "12"  // Which icon state to call
		density = 1
		opacity = 0


	Doorway13// The name of the turf
		icon = 'Devils Doorway.dmi' // Which icon file to open
		icon_state = "13"  // Which icon state to call
		density = 1
		opacity = 0

	Doorway14// The name of the turf
		icon = 'Devils Doorway.dmi' // Which icon file to open
		icon_state = "14"  // Which icon state to call
		density = 1
		opacity = 0


	DoorwayStairsDown// The name of the turf
		icon = 'Devils Doorway.dmi' // Which icon file to open
		density = 0
		Enter()
			usr.loc=locate(188,193,4)


	DoorwayStairsUp// The name of the turf
		icon = 'Devils Doorway.dmi' // Which icon file to open
		density = 0
		Enter()
			usr.loc=locate(165,196,4)


	grav// The name of the turf
		icon = 'Gravitron3.bmp' // Which icon file to open
		icon_state = ""  // Which icon state to call
		density = 1
		opacity = 0

obj
	PBag
		icon = 'Apoc Pbags.dmi'
		icon_state = "apocbag"
		density = 1
		verb
			Attack()
				set name = "Punching bag"
				set category = "Training"
				set src in oview(1)
				if(usr.flight == 1)
					usr << "Not while flying."
					return
				if (usr.meditate==1)
					usr<<"Not while meditating"
					return
				if(usr.dir == 4||usr.dir == 3)
					flick("apocbag2",src)
					flick("weight-training-right", usr)
					usr.move = 1
					usr.icon_state = ""
					usr.exp += (rand(1,70))
					usr.maxpowerlevel += (rand(100,600))
					usr.punchstrength += (rand(20,60))
					usr.kickstrength += (rand(10,30))
					usr.defense += (rand(10,30))
					usr.meditate = 0
					usr.levelcheck()
				else
					usr << "You must face the punching bag."

obj
	SBag
		icon = 'Apoc Pbags.dmi'
		icon_state = "apocbag3"
		density = 1
		verb
			Attack()
				set name = "Speed bag"
				set category = "Training"
				set src in oview(1)
				if(usr.flight == 1)
					usr << "Not while flying."
					return
				if (usr.meditate==1)
					usr<<"Not while meditating"
					return
				if(usr.dir == 4||usr.dir == 3)
					flick("apocbag4",src)
					flick("weight-training-right", usr)
					usr.move = 1
					usr.icon_state = ""
					usr.exp += (rand(1,30))
					usr.maxpowerlevel += (rand(50,300))
					usr.punchstrength += (rand(10,30))
					usr.kickstrength += (rand(20,60))
					usr.defense += (rand(10,30))
					usr.meditate = 0
					usr.levelcheck()
				else
					usr << "You must face the speed bag."

turf
	ghost
		icon = 'Rajin Custom.dmi'
		icon_state = "ghost"
		density = 0
		opacity = 0


	Tomb
		icon = 'Tomb Stone.dmi'
		icon_state = ""
		density = 1
		opacity = 0

	tableM// The name of the turf
		icon = 'house_furniture.dmi' // Which icon file to open
		icon_state = "red table"  // Which icon state to call
		density = 1
		opacity = 0


	tableR// The name of the turf
		icon = 'house_furniture.dmi' // Which icon file to open
		icon_state = "red right"  // Which icon state to call
		density = 1
		opacity = 0


	tableL// The name of the turf
		icon = 'house_furniture.dmi' // Which icon file to open
		icon_state = "red left"  // Which icon state to call
		density = 1
		opacity = 0


	stool// The name of the turf
		icon = 'turfs.dmi' // Which icon file to open
		icon_state = "chair"  // Which icon state to call
		density = 0
		opacity = 0

	chair2// The name of the turf
		icon = 'furniture.dmi' // Which icon file to open
		icon_state = "ThroneBlack"  // Which icon state to call
		density = 0
		opacity = 0


	roundtable// The name of the turf
		icon = 'house_furniture.dmi' // Which icon file to open
		icon_state = "round table"  // Which icon state to call
		density = 1
		opacity = 0

obj
	MatrixDoor// The name of the turf
		icon = 'Matrix.dmi' // Which icon file to open
		icon_state = ""  // Which icon state to call
		density = 1
		verb
			Open()
				set src in oview(1)
				flick("opening",src)
				density = 0
				icon_state = "open"
				sleep(40)
				density = 0
				flick("closing",src)
				density = 1
				icon_state = ""
				density = 1


obj
	MatrixDoorL// The name of the turf
		icon = 'Matrix.dmi' // Which icon file to open
		icon_state = "left"  // Which icon state to call
		density = 1
		verb
			Open()
				set src in oview(1)
				flick("openingside",src)
				density = 0
				icon_state = "open"
				sleep(40)
				density = 0
				flick("closingside",src)
				density = 1
				icon_state = "left"
				density = 1

obj
	MatrixDoorR// The name of the turf
		icon = 'Matrix.dmi' // Which icon file to open
		icon_state = "right"  // Which icon state to call
		density = 1
		verb
			Open()
				set src in oview(1)
				flick("openingside",src)
				density = 0
				icon_state = "open"
				sleep(40)
				density = 0
				flick("closingside",src)
				density = 1
				icon_state = "right"
				density = 1


turf
	icewall// The name of the turf
		icon = 'terrain.dmi' // Which icon file to open
		icon_state = "ice"  // Which icon state to call
		density = 1
		opacity = 1


	grass2// The name of the turf
		icon = 'terrain.dmi' // Which icon file to open
		icon_state = "grass2"  // Which icon state to call
		density = 0
		opacity = 0

	waterwall// The name of the turf
		icon = 'turfs.dmi' // Which icon file to open
		icon_state = "wover"  // Which icon state to call
		density = 1
		opacity = 0


	Floor// The name of the turf
		icon = 'Time Warp.dmi' // Which icon file to open
		icon_state = "14"  // Which icon state to call
		density = 0
		opacity = 0


	whitetile// The name of the turf
		icon = 'turfs7.dmi' // Which icon file to open
		icon_state = "white tile"  // Which icon state to call
		density = 0
		opacity = 0

turf // marks this section as a turf part
	redfloor// The name of the turf
		icon = 'terrain.dmi' // Which icon file to open
		icon_state = "redfloor"  // Which icon state to call
		density = 0
		opacity = 0


	tree11// The name of the turf
		icon = 'turfs8.dmi' // Which icon file to open
		icon_state = "t1"  // Which icon state to call
		density = 1
		opacity = 0

turf
	tree12
		icon = 'turfs8.dmi'
		icon_state = "t2"
		density = 1
		opacity = 0

turf
	tree13
		icon = 'turfs8.dmi'
		icon_state = "t3"
		density = 1
		opacity = 0

turf
	tree14
		icon = 'turfs8.dmi'
		icon_state = "t4"
		density = 1
		opacity = 0

turf
	tree15
		icon = 'turfs8.dmi'
		icon_state = "t5"
		density = 1
		opacity = 0

turf
	tree16
		icon = 'turfs8.dmi'
		icon_state = "t6"
		density = 1
		opacity = 0

turf // marks this section as a turf part
	stairs// The name of the turf
		icon = 'tiles.dmi' // Which icon file to open
		icon_state = "stairs2"  // Which icon state to call
		density = 0
		opacity = 0

turf // marks this section as a turf part
	waterfall// The name of the turf
		icon = 'terrain.dmi' // Which icon file to open
		icon_state = "waterfall3"  // Which icon state to call
		density = 1
		opacity = 0

turf // marks this section as a turf part
	cliff// The name of the turf
		icon = 'turfs6.dmi' // Which icon file to open
		icon_state = "cliff1212"  // Which icon state to call
		density = 1
		opacity = 0

turf // marks this section as a turf part
	grass// The name of the turf
		icon = 'turfs6.dmi' // Which icon file to open
		icon_state = "grass121"  // Which icon state to call
		density = 0
		opacity = 0

turf
	lava// The name of the turf
		icon = 'Time Warp.dmi' // Which icon file to open
		icon_state = "15"  // Which icon state to call
		density = 1
		opacity = 0

turf // marks this section as a turf part
	bridgeN// The name of the turf
		icon = 'Terrain.dmi' // Which icon file to open
		icon_state = "bridgesn"  // Which icon state to call
		density = 0
		opacity = 0

turf // marks this section as a turf part
	bridgeW// The name of the turf
		icon = 'Terrain.dmi' // Which icon file to open
		icon_state = "bridgesw"  // Which icon state to call
		density = 0
		opacity = 0

	statueT// The name of the turf
		icon = 'Rajin Custom.dmi' // Which icon file to open
		icon_state = "top"  // Which icon state to call
		density = 1
		opacity = 0

	statueB// The name of the turf
		icon = 'Rajin Custom.dmi' // Which icon file to open
		icon_state = "bot"  // Which icon state to call
		density = 1
		opacity = 0

turf
	wing1
		icon = 'turfs7.dmi'
		icon_state = "wing1"
		density = 1
		opacity = 0

turf
	wing2
		icon = 'turfs7.dmi'
		icon_state = "wing2"
		density = 1
		opacity = 0

turf
	wing3
		icon = 'turfs7.dmi'
		icon_state = "wing3"
		density = 1
		opacity = 0

turf
	wing4
		icon = 'turfs7.dmi'
		icon_state = "wing4"
		density = 1
		opacity = 0

turf // marks this section as a turf part
	redblue// The name of the turf
		icon = 'turfs6.dmi' // Which icon file to open
		icon_state = "redblue"  // Which icon state to call
		density = 1
		opacity = 0
turf // marks this section as a turf part
	mistR// The name of the turf
		icon = 'terrain.dmi' // Which icon file to open
		icon_state = "mistright"  // Which icon state to call
		density = 0
		opacity = 0

turf // marks this section as a turf part
	mist// The name of the turf
		icon = 'terrain.dmi' // Which icon file to open
		icon_state = "mist"  // Which icon state to call
		density = 0
		opacity = 0

turf // marks this section as a turf part
	mistL// The name of the turf
		icon = 'terrain.dmi' // Which icon file to open
		icon_state = "mistleft"  // Which icon state to call
		density = 0
		opacity = 0

turf // marks this section as a turf part
	fire1// The name of the turf
		icon = 'house_furniture.dmi' // Which icon file to open
		icon_state = "fire l"  // Which icon state to call
		density = 1
		opacity = 0

turf // marks this section as a turf part
	fire2// The name of the turf
		icon = 'house_furniture.dmi' // Which icon file to open
		icon_state = "fire r"  // Which icon state to call
		density = 1
		opacity = 0

turf // marks this section as a turf part
	fire3// The name of the turf
		icon = 'house_furniture.dmi' // Which icon file to open
		icon_state = "fire br"  // Which icon state to call
		density = 1
		opacity = 0

turf // marks this section as a turf part
	fire4// The name of the turf
		icon = 'house_furniture.dmi' // Which icon file to open
		icon_state = "fire bl"  // Which icon state to call
		density = 1
		opacity = 0

turf // marks this section as a turf part
	couchL// The name of the turf
		icon = 'house_furniture.dmi' // Which icon file to open
		icon_state = "couch left"  // Which icon state to call
		density = 0
		opacity = 0

turf // marks this section as a turf part
	couchR// The name of the turf
		icon = 'house_furniture.dmi' // Which icon file to open
		icon_state = "couch right"  // Which icon state to call
		density = 0
		opacity = 0

turf // marks this section as a turf part
	bed// The name of the turf
		icon = 'house_furniture.dmi' // Which icon file to open
		icon_state = "bed"  // Which icon state to call
		density = 0
		opacity = 0

turf // marks this section as a turf part
	bedtop// The name of the turf
		icon = 'house_furniture.dmi' // Which icon file to open
		icon_state = "bed top"  // Which icon state to call
		density = 0
		opacity = 0

turf // marks this section as a turf part
	xero// The name of the turf
		icon = 'SkillSmith_Xero.bmp' // Which icon file to open
		icon_state = ""  // Which icon state to call
		density = 1
		opacity = 0

turf // marks this section as a turf part
	icefloor// The name of the turf
		icon = 'icefloor.dmi' // Which icon file to open
		icon_state = ""  // Which icon state to call
		density = 0
		opacity = 0

mob
	other
		Kirby
			name = "Apocalyptic Guard"
			icon = 'KirbyAdvance.dmi'
			icon_state = ""
			density = 1
			verb
				Talk()
					set src in oview(1)
					set category = "Communication"
					alert("Hello, I am the Kurai Shinzui Teacher")
					switch(input("Do you wish to follow in the path of the Almighty Rajin?", text) in list ("Yes","No"))
						if("Yes")
							if(usr.guild == "Apocalyptic Realm")
								alert("Good, lets get started.")
								alert("Remember this is no simple task and takes time.")
								alert("Hmm, it seems your current powerlevel is [usr.maxpowerlevel]!")
								if(usr.maxpowerlevel < 100000000)
									alert("You need to be a stronger! Dont bother me again until you are.")
								if(usr.maxpowerlevel >= 100000000)
									alert("That much power is rare in this Realm!")
									alert("This should be more simple for you, but don't slack off!")
									alert("First You need to find the pure evil you have inside of you. Similar to unlocked potential. Once you have found that push it outward with all your might!!!")
									view() << "-[usr] screams-  AHHHHHHHHHHHH!"
									sleep(30)
									alert("You call that pushing! Push Damn it!! PUSH!!!")
									view() << "-[usr] screams- <font color=red><font size=2>AAAHHHHHHHHHHHHHHH!!"
									sleep(20)
									alert("Good, you found your anger. Now the next step if more difficult. You need to remove your soul.")
									sleep(20)
									alert("Don't act so shocked! It's not like you needed it anyway. Remove your soul!")
									view() << "-[usr] says-<font color = red>What's! What's Happening To Me!?!"
									sleep(15)
									view() << "<font size=2>NOOOOOOOOOO!!!! DONT TAKE IT!!!!!"
									sleep(10)
									view() << "<font color=red><font size=2>AAAAHHHHHHHHHHHHHHH!!"
									sleep(20)
									view() << "<b>[usr] has removed their soul!"
									usr.contents += new /obj/Kurai_Shinzui
									alert("You have mastered the rare art of Kurai Shinzui, none shall stand in your way.")
									alert("HEY! One more thing. Now that you have no soul you arn't a [usr.race] anymore. You are one of the Kurai Shinzui. If you want to regain control of a form similar to your past one then you can hit revert. Although it wont be exactly the same.")
									alert("Now get out of my sight!")
							else
								alert("How'd you get in here? Your Not Even In This Guild! If you dont get out now Rajin will jail you!!")


mob
	Pooch
		icon = 'Kero.dmi'
		icon_state = ""
		move = 1
		verb
			Talk()
				set src in oview(2)
				set category = "Communication"
				alert("Hi!!")
		New()
			wander()
		proc/wander()
			set background=1
			while(src)
				walk_rand(src,rand(5,7))
				sleep(100)


obj
	Kurai_Shinzui
		verb
			KuraiShinzui()
				set category="Skills"
				set name ="Kurai Shinzui"
				switch(input("Which demonic form do you which to become?","Kurai Shinzui",text) in list("Kurai Shinzui","Kurai Shinzui-2","Kurai Shinzui-3","Kurai Shinzui-4","Full Kurai Shinzui","Revert"))
					if("Kurai Shinzui")
						if(usr.state == "Normal")
							if(usr.maxpowerlevel >= 100000000)
							//	usr.oicon = usr.icon
								usr.state = "Kurai Shinzui"
								view() << "[usr] Screams: <font color = red font size = 1> AAHHHHHHHHH!!"
								view() << "<font color = yellow>-[usr]'s body begins to morf into a pure darkness form unlike any other!"
								usr.icon = 'Shadow Yellow.dmi'
								usr.state = ""
								usr.powerlevel = usr.maxpowerlevel * 10
								flick("trans",usr)
								usr.overlays += "aura-on"
								usr.state = "Kurai Shinzui"
							else
								usr << "<i>You are too puny..."
						else
							usr << "<i>You have unlocked your darkness as much as you can in the current form."
					if("Kurai Shinzui-2")
						if(usr.state == "Normal")
							if(usr.maxpowerlevel >= 250000000)
								usr.state = "Kurai Shinzui-2"
								view() << "[usr] Screams: <font color = red font size = 1> AAHHHHHHHHH!!"
								view() << "<font color = red>-[usr]'s body begins to morf into a pure darkness form stronger than the origanal!!"
								usr.icon = 'Shadow Red.dmi'
								usr.powerlevel = usr.maxpowerlevel * 20
								flick("trans",usr)
								usr.overlays += "aura-on"
								usr.state = "Kurai Shinzui-2"
							else
								usr << "<i>You are too puny..."
						else
							usr << "<i>You have unlocked your darkness as much as you can in the current form."
					if("Kurai Shinzui-3")
						if(usr.state == "Normal")
							if(usr.maxpowerlevel >= 500000000)
								usr.state = "Kurai Shinzui-3"
								view() << "[usr] Screams: <font color = red font size = 1> AAHHHHHHHHH!!"
								view() << "<font color = blue>-[usr]'s body begins to morf into a pure darkness form that makes you tremble!!!"
								usr.icon = 'Shadow Blue.dmi'
								usr.powerlevel = usr.maxpowerlevel * 30
								flick("trans",usr)
								usr.overlays += "aura-on"
								usr.state = "Kurai Shinzui-3"
							else
								usr << "<i>You are too puny..."
						else
							usr << "<i>You have unlocked your darkness as much as you can in the current form."
					if("Kurai Shinzui-4")
						if(usr.state == "Normal")
							if(usr.maxpowerlevel >= 750000000)
								usr.state = "Kurai Shinzui-4"
								view() << "[usr] Screams: <font color = red font size = 5> AAHHHHHHHHH!!"
								view() << "<font color = green><font size=1>-[usr]'s body begins to morf into a pure darkness form that cannot be stopped!!!!"
								flick("trans",usr)
								usr.icon = 'Shadow Green.dmi'
								usr.powerlevel = usr.maxpowerlevel * 40
								flick("trans",usr)
								usr.overlays += "aura-on"
								usr.state = "Kurai Shinzui-4"
							else
								usr << "<i>You are too puny..."
						else
							usr << "<i>You have unlocked your darkness as much as you can in the current form."
					if("Full Kurai Shinzui")
						if(usr.state == "Normal")
							if(usr.maxpowerlevel >= 1000000000)
								usr.state = "Full Kurai Shinzui"
								view() << "[usr] Screams: <font color = red font size = 5> AAHHHHHHHHH!!"
								view() << "<font color = white> <font size = 1>-[usr]'s body begins to morf into a full darkness form that slotters all whom stand in its way!!!!!"
								usr.icon = 'Shadow Black.dmi'
								usr.powerlevel = usr.maxpowerlevel * 50
								flick("trans",usr)
								usr.overlays += "aura-on"
								usr.state = "Full Kurai Shinzui"
							else
								usr << "<i>You are too puny..."
						else
							usr << "<i>You have unlocked your darkness as much as you can in the current form."
					if("Revert")
						if(usr.state == "Normal")
							usr << "You are reverted already."
						else
							view() << "<font color = green>-[usr.name]<font color = white> begins to revert!"
							usr.icon -= 'Shadow Yellow.dmi'
							usr.icon -= 'Shadow Red.dmi'
							usr.icon -= 'Shadow Blue.dmi'
							usr.icon -= 'Shadow Green.dmi'
							usr.icon -= 'Shadow Black.dmi'
							usr.overlays -= "aura-on"
							usr.icon=usr.oicon
							usr.state = "Normal"
							if(usr.powerlevel >= usr.maxpowerlevel)
								usr.powerlevel = usr.maxpowerlevel
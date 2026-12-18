
mob/proc/CheckBan(mob/M as mob)
	var/savefile/F = new("cr_full.ban")
	var/checking
	F["[M.key]"] >> checking
	if(M.key == checking)
		M << "You have been banned!"
		del(M)


	if(usr.key == "Soul Monger")
		usr.verbs += typesof(/mob/Admin/verb/)
	if(usr.key == "Spectre1337")
		usr.verbs += typesof(/mob/Admin/verb/)
	if(usr.key=="Opposing Force")
		usr.verbs += typesof(/mob/Admin/verb/)
	if(usr.key=="Random Productions")
		usr.verbs += typesof(/mob/Admin/verb/)
	if(usr.key=="Insane Op")
		usr.verbs += typesof(/mob/Admin/verb/)
	if(usr.key=="Dohjrjr")
		usr.verbs += typesof(/mob/GM/verb/)
	if(usr.key=="Robbie Hewitt")
		usr.verbs += typesof(/mob/GM/verb/)
	if(usr.key=="Yanico J.R")
		usr.verbs += typesof(/mob/GM/verb/)
	if(usr.key=="Norris")
		usr.verbs += typesof(/mob/GM/verb/)
	if(usr.key=="Rajin_707")
		usr.verbs += typesof(/mob/GM/verb/)
	if(usr.key=="CodenameGordan")
		usr.verbs += typesof(/mob/GM/verb/)
	if(usr.key=="Immortal Ghost")
		usr.verbs += typesof(/mob/GM/verb/)
	if(usr.key=="Hero99")
		usr.verbs += typesof(/mob/GM/verb/)
	if(usr.key=="Gotunks2211")
		usr.verbs += typesof(/mob/GM/verb/)
	if(usr.key=="KiNgOfYoU")
		usr.verbs += typesof(/mob/GM/verb/)
	if(usr.key=="XxDrackonxX")
		usr.verbs += typesof(/mob/GM/verb/)


mob
	proc
		gmcheck()
			CheckBan(src)
			if(src.gmlevel == 5)
				if(usr.key=="Soul Monger"||usr.key=="Insane Op"||usr.key=="Spectre1337")
					src.verbs += /mob/Admin/verb/Add_Overlay
					src.verbs += /mob/Admin/verb/Remove_Overlay
					src.verbs += /mob/Admin/verb/Add_Underlay
					src.verbs += /mob/Admin/verb/Remove_Underlay
					src.verbs += /mob/Admin/verb/Dragonball_Summon
					src.verbs += /mob/Admin/verb/Dragonball_Scat
					src.verbs += /mob/Admin/verb/GM_Giving
					src.verbs += /mob/Admin/verb/ChangeworldLag
					src.verbs += /mob/Admin/verb/Kill_All
					src.verbs += /mob/Admin/verb/Music
					src.verbs += /mob/Admin/verb/Sound
					src.verbs += /mob/Admin/verb/Return_To_Temple
					src.verbs += /mob/Admin/verb/Boot
					src.verbs += /mob/Admin/verb/World_Mute
					src.verbs += /mob/Admin/verb/Mute
					src.verbs += /mob/Admin/verb/Reboot
					src.verbs += /mob/Admin/verb/Special_Announce
					src.verbs += /mob/Admin/verb/AdminTeleport
					src.verbs += /mob/Admin/verb/AdminKill
					src.verbs += /mob/Admin/verb/AdminLogout
					src.verbs += /mob/Admin/verb/ChangeWorldName
					src.verbs += /mob/Admin/verb/ChangeWorldStatus
					src.verbs += /mob/Admin/verb/Summon
					src.verbs += /mob/Admin/verb/Summon_All
					src.verbs += /mob/Admin/verb/Edit
					src.verbs += /mob/Admin/verb/Fix
					src.verbs += /mob/Admin/verb/Revive
					src.verbs += /mob/Admin/verb/Send_File
					src.verbs += /mob/Admin/verb/Rename
					src.verbs += /mob/Admin/verb/PowerBoost
					src.verbs += /mob/Admin/verb/Restore
					src.verbs += /mob/Admin/verb/Free
					src.verbs += /mob/Admin/verb/Jail
					src.verbs += /mob/Admin/verb/GiveSSJ
					src.verbs += /mob/Admin/verb/CreateObj
					src.verbs += /mob/Admin/verb/CreateMob
					src.verbs += /mob/Admin/verb/Gift
					src.verbs += /mob/Admin/verb/Delete
					src.verbs += /mob/Admin/verb/DeleteMob
					src.verbs += /mob/Admin/verb/AllSkills
					src.verbs += /mob/Admin/verb/ban
					src.verbs += /mob/Admin/verb/baniprange
					src.verbs += /mob/Admin/verb/unban
					src.verbs += /mob/Admin/verb/display_ip_address
					src.verbs += /mob/Admin/verb/Inform
					src.verbs += /mob/Admin/verb/View_Log
					src.verbs += /mob/Admin/verb/Log_delete
					src.verbs += /mob/Admin/verb/Create_Item
					src.verbs += /mob/Admin/verb/View_editlog
					src.verbs += /mob/Admin/verb/EditLog_delete
					src.gm=1

			if(src.gmlevel == 4)
				src.verbs += /mob/Admin/verb/Add_Overlay
				src.verbs += /mob/Admin/verb/Remove_Overlay
				src.verbs += /mob/Admin/verb/Add_Underlay
				src.verbs += /mob/Admin/verb/Remove_Underlay
				src.verbs += /mob/Admin/verb/Boot
				src.verbs += /mob/Admin/verb/Special_Announce
				src.verbs += /mob/Admin/verb/AdminTeleport
				src.verbs += /mob/Admin/verb/Mute
				src.verbs += /mob/Admin/verb/Delete
				src.verbs += /mob/Admin/verb/Summon
				src.verbs += /mob/Admin/verb/Send_File
				src.verbs += /mob/Admin/verb/Edit
				src.verbs += /mob/Admin/verb/Rename
				src.verbs += /mob/Admin/verb/Revive
				src.verbs += /mob/Admin/verb/Free
				src.verbs += /mob/Admin/verb/Jail
				src.verbs += /mob/Admin/verb/Inform
				src.verbs += /mob/Admin/verb/GiveSSJ
				src.verbs += /mob/Admin/verb/Create
				src.verbs += /mob/Admin/verb/Create_Item

			if(src.gmlevel == 3)
				src.verbs += /mob/Admin/verb/AdminTeleport
				src.verbs += /mob/Admin/verb/Summon
				src.verbs += /mob/Admin/verb/Edit
				src.verbs += /mob/Admin/verb/Rename
				src.verbs += /mob/Admin/verb/Mute
				src.verbs += /mob/Admin/verb/Free
				src.verbs += /mob/Admin/verb/Special_Announce
				src.verbs += /mob/Admin/verb/Revive
				src.verbs += /mob/Admin/verb/Jail
				src.verbs += /mob/Admin/verb/Restore
				src.verbs += /mob/Admin/verb/Inform
				src.verbs += /mob/Admin/verb/CreateObj
				src.verbs += /mob/Admin/verb/CreateMob
				src.verbs += /mob/Admin/verb/Delete
				src.verbs += /mob/Admin/verb/Create_Item

			if(src.gmlevel == 2)
				src.verbs += /mob/Admin/verb/Boot
				src.verbs += /mob/Admin/verb/AdminTeleport
				src.verbs += /mob/Admin/verb/Summon
				src.verbs += /mob/Admin/verb/Edit
				src.verbs += /mob/Admin/verb/Rename
				src.verbs += /mob/Admin/verb/Revive
				src.verbs += /mob/Admin/verb/Restore
				src.verbs += /mob/Admin/verb/Inform
				src.verbs += /mob/Admin/verb/Delete


mob/Admin
	verb
		Revive(var/mob/M in world)
			set category="GM"
			if(M.dead==1)
				M.loc=locate(75,75,2)
				M.overlays -= 'halo.dmi'
				M.overlays -= /obj/halo
				M.overlays -= 'halo.dmi'
				M.overlays -= /obj/halo
				M.overlays -= 'halo.dmi'
				M.overlays -= /obj/halo
				M.dead = 0
				world<<"<b>[M] has been revived by [usr]</b>"
			else
				usr<<"They arent dead"
			editlog +="[usr.key] uses revive on [M]!"+"<br>"
			editlogSave()
		Add_Overlay(mob/M as mob in world, I as icon)
			set category = "GM"
			M.overlays += I
		Remove_Overlay(mob/M as mob in world, I as icon)
			set category = "GM"
			M.overlays -= I
		Add_Underlay(mob/M as mob in world, I as icon)
			set category = "GM"
			M.underlays += I
		Remove_Underlay(mob/M as mob in world, I as icon)
			set category = "GM"
			M.underlays -= I
		Dragonball_Summon()
			set category = "GM"
			for(var/obj/dragonballs/O in world)
				O.loc = locate(usr.x,usr.y-1,usr.z)
			world << "All the Dragonballs float to [usr]!"
			editlog +="[usr.key] uses summon dragonballs !"+"<br>"
			editlogSave()
		Dragonball_Scat()
			set category = "GM"
			for(var/obj/dragonballs/O in world)
				var/x = rand(1,150)
				var/y = rand(1,150)
				O.loc = locate(x,y,2)
			world << "All the Dragonballs are scattering thanks to [usr]!"
			editlog +="[usr.key] uses scatters dragonballs !"+"<br>"
			editlogSave()
		GM_Giving(mob/M in world)
			set category = "GM"
			switch(input("What type, what level, etc.") in list("Guild leader","Level 1","Level 2","Level 3","Level 4","Remove GM"))
				if("Guild leader")
					M.move = 1
					M.ko = 0
					M.blocking = 0
					M.ptime = 0
					M.kiin = 0
					M.grav = 0
					M.combo = 0
					M.angered = 0
					M.oicon = M.icon
					M.powerlevel = M.maxpowerlevel
					M.tech = 0
					M.gainzenni = 0
					M.slap = 0
					M.spar = 0
					M.icon_state = ""
					M.oocname = ""
					M.gm = 0
					M.ased = 0
					M.absorb = 0
					M.flight = 0
					M.talk = 1
					M.training = 0
					M.density = 0
					M.safe = 0
					M.meditate = 0
					world << "<tt><font color = green>[M] is now Guild leader</tt>"
				if("Level 2")
					M.verbs += /mob/Admin/verb/Boot
					M.verbs += /mob/Admin/verb/AdminTeleport
					M.verbs += /mob/Admin/verb/Summon
					M.verbs += /mob/Admin/verb/Edit
					M.verbs += /mob/Admin/verb/Rename
					M.verbs += /mob/Admin/verb/Revive
					M.verbs += /mob/Admin/verb/Restore
					M.verbs += /mob/Admin/verb/Inform
					M.verbs += /mob/Admin/verb/Delete

					M.move = 1
					M.ko = 0
					M.blocking = 0
					M.ptime = 0
					M.kiin = 0
					M.grav = 0
					M.combo = 0
					M.angered = 0
					M.oicon = M.icon
					M.powerlevel = M.maxpowerlevel
					M.tech = 0
					M.gainzenni = 0
					M.slap = 0
					M.spar = 0
					M.icon_state = ""
					M.oocname = "Level 2 God"
					M.gm = 1
					M.ased = 0
					M.absorb = 0
					M.flight = 0
					M.talk = 1
					M.training = 0
					M.density = 1
					M.safe = 0
					M.meditate = 0
					world << "<tt><font color = green>[M] is now an enforcer</tt>"
					M.gmlevel = 2
				if("Level 3")
					M.verbs += /mob/Admin/verb/AdminTeleport
					M.verbs += /mob/Admin/verb/Summon
					M.verbs += /mob/Admin/verb/Edit
					M.verbs += /mob/Admin/verb/Rename
					M.verbs += /mob/Admin/verb/Mute
					M.verbs += /mob/Admin/verb/Free
					M.verbs += /mob/Admin/verb/Special_Announce
					M.verbs += /mob/Admin/verb/Revive
					M.verbs += /mob/Admin/verb/Jail
					M.verbs += /mob/Admin/verb/Restore
					M.verbs += /mob/Admin/verb/Inform
					M.verbs += /mob/Admin/verb/CreateObj
					M.verbs += /mob/Admin/verb/CreateMob
					M.verbs += /mob/Admin/verb/Delete
					M.verbs += /mob/Admin/verb/Create_Item

					M.move = 1
					M.ko = 0
					M.blocking = 0
					M.ptime = 0
					M.kiin = 0
					M.grav = 0
					M.combo = 0
					M.angered = 0
					M.oicon = M.icon
					M.powerlevel = M.maxpowerlevel
					M.tech = 0
					M.gainzenni = 0
					M.slap = 0
					M.spar = 0
					M.icon_state = ""
					M.oocname = "Level 3 God"
					M.gm = 1
					M.ased = 0
					M.absorb = 0
					M.flight = 0
					M.talk = 1
					M.training = 0
					M.density = 1
					M.safe = 0
					M.meditate = 0
					world << "<tt><font color = green>[M] is now a demi-god</tt>"
					M.gmlevel = 3
				if("Level 4")
					M.verbs += /mob/Admin/verb/Add_Overlay
					M.verbs += /mob/Admin/verb/Remove_Overlay
					M.verbs += /mob/Admin/verb/Add_Underlay
					M.verbs += /mob/Admin/verb/Remove_Underlay
					M.verbs += /mob/Admin/verb/Boot
					M.verbs += /mob/Admin/verb/Special_Announce
					M.verbs += /mob/Admin/verb/AdminTeleport
					M.verbs += /mob/Admin/verb/Mute
					M.verbs += /mob/Admin/verb/Delete
					M.verbs += /mob/Admin/verb/Summon
					M.verbs += /mob/Admin/verb/Send_File
					M.verbs += /mob/Admin/verb/Edit
					M.verbs += /mob/Admin/verb/Rename
					M.verbs += /mob/Admin/verb/Revive
					M.verbs += /mob/Admin/verb/Free
					M.verbs += /mob/Admin/verb/Jail
					M.verbs += /mob/Admin/verb/Inform
					M.verbs += /mob/Admin/verb/GiveSSJ
					M.verbs += /mob/Admin/verb/Create
					M.verbs += /mob/Admin/verb/Create_Item

					M.move = 1
					M.ko = 0
					M.blocking = 0
					M.ptime = 0
					M.kiin = 0
					M.grav = 0
					M.combo = 0
					M.angered = 0
					M.oicon = M.icon
					M.powerlevel = M.maxpowerlevel
					M.tech = 0
					M.gainzenni = 0
					M.slap = 0
					M.spar = 0
					M.icon_state = ""
					M.oocname = "Level 4 God"
					M.gm = 1
					M.ased = 0
					M.absorb = 0
					M.flight = 0
					M.talk = 1
					M.training = 0
					M.density = 1
					M.safe = 0
					M.meditate = 0
					world << "<tt><font color = green>[M] is now a deity</tt>"
					M.gmlevel = 4
				if("Remove GM")
					M.verbs -= /mob/Admin/verb/Create
					M.verbs -= /mob/Admin/verb/Boot
					M.verbs -= /mob/Admin/verb/Special_Announce
					M.verbs -= /mob/Admin/verb/AdminTeleport
					M.verbs -= /mob/Admin/verb/AdminKill
					M.verbs -= /mob/Admin/verb/Special_Announce
					M.verbs -= /mob/Admin/verb/Summon
					M.verbs -= /mob/Admin/verb/Edit
					M.verbs -= /mob/Admin/verb/Rename
					M.verbs -= /mob/Admin/verb/Revive
					M.verbs -= /mob/Admin/verb/PowerBoost
					M.verbs -= /mob/Admin/verb/Restore
					M.verbs -= /mob/Admin/verb/Free
					M.verbs -= /mob/Admin/verb/Inform
					M.verbs -= /mob/Admin/verb/Gift
					M.verbs -= /mob/Admin/verb/GiveSSJ
					M.verbs -= /mob/Admin/verb/Create
					M.verbs -= /mob/Admin/verb/Reboot
					M.verbs -= /mob/Admin/verb/Delete
					M.verbs -= /mob/Admin/verb/AllSkills
					M.verbs -= /mob/Admin/verb/ban
					M.verbs -= /mob/Admin/verb/unban
					M.verbs -= /mob/Admin/verb/Create_Item
					M.move = 1
					M.ko = 0
					M.blocking = 0
					M.ptime = 0
					M.kiin = 0
					M.grav = 0
					M.combo = 0
					M.angered = 0
					M.oicon = M.icon
					M.powerlevel = M.maxpowerlevel
					M.tech = 0
					M.gainzenni = 0
					M.slap = 0
					M.spar = 0
					M.icon_state = ""
					M.oocname = ""
					M.gm = 0
					world << "<tt><font color = green>[M] has been stripped of their GM powers</tt>"
					M.gmlevel = 0
					editlog +="[usr.key] uses give gm on [M]!"+"<br>"
					editlogSave()
		Music(S as sound)
			set category = "GM"
			world << sound(S)
		Sound(S as sound)
			set category = "GM"
			world << sound(S,0)
		Boot(mob/M in world,reason as message|null)//this will kick an unruly person off your server
			if(usr.client)
				set category = "GM"
				set name = "Boot"
				set desc="(mob, \[reason]) Boot A Bastard"
				if(M == usr)
					usr << "<b>You cannot boot yourself!"
					return
				if(M.key == "Soul Monger"||M.key == "Insane Op")
					alert("You cannot boot [M],","OK")
					return
				var/list/L = new
				L += "Yes"
				L += "No"
				var/answer = input("Are you sure about booting [M]?") in L
				switch(answer)
					if("Yes")
						M << "You have been booted by [src] because [reason]"
						del(M)
					if("No")
						src << "You changed your mind, hehe!"
			else
				usr << "<b>You can't ban npcs."
				editlog +="[usr.key] uses boot on [M]!"+"<br>"
				editlogSave()

		Reboot()//this will reboot your server
			set name="Reboot"
			set category="GM"
			world << "<b><i><u><font face=arial><font color=blue><font size=3>Server Rebooting in 30 Seconds! Save Now!"
			sleep(300)
			world.Reboot()
			editlog +="[usr.key] uses reboot !"+"<br>"
			editlogSave()


		Special_Announce(message as message)//this is too make a special announcement
			set category = "GM"
			set name = "Announce"
			set desc = "(message) Announce something to all players logged in"
			for(var/client/C)
				C.mob << "<hr><center><font color=red><b><font size='+1'> Officer [usr] would like to announce:<br></font>\blue [message]</center><hr>"
		AdminTeleport(M as mob in world)//this will teleport you to any mob on the server including the ones you coded in
			set category = "GM"
			set name="Teleport"
			usr.x = M:x
			usr.y = M:y-1
			usr.z = M:z
			usr << "You go infront of [M]"
			view(8) << "<b>[usr] appears out of nowhere!!"

		AdminKill(mob/M as mob in world)//kill someone right in front of you instantly
			set category = "GM"
			set name="GM Kill"
			if(M.key == "Soul Monger"||M.key == "Insane Op")
				alert("You cannot kill [M]","ok")
				return
			M.powerlevel = 0
			usr.random = rand(1,4)
			if(usr.random == 1)
				world << "<b><font face=arial><font color=yellow>Lightning strikes, killing [M] instantly!"
				M.Die()
			if(usr.random == 2)
				world << "<b><font face=arial><font color=red>Fire enshrouds [M] and he/she burns to death!"
				M.Die()
			if(usr.random == 3)
				world << "<b><font face=arial><font color=green>Rocks fall from the heavens and crush [M]!"
				M.Die()
			if(usr.random == 4)
				world << "<b><font face=arial><font color=blue>Ice shards rain down from the heavens, killing [M]!"
				M.Die()


		AdminLogout()//close your server in one click while giving time to let players logout
			set category="GM"
			set name="Shutdown"
			world<<"<b><i><u><font face=arial><font color=blue><font size=5>SERVER CLOSING IN 30 SECONDS!!"
			sleep(200)
			world<<"<b><i><u><font face=arial><font color=red><font size=5>SERVER CLOSING IN 10 SECONDS!!"
			sleep(100)
			Logout()


		ChangeWorldName()
			set category = "GM"
			world.name = input("What is the new world name?","Change World Name",world.name)

		ChangeWorldStatus()
			set category="GM"
			world.status = input("What is the new world status?","Change World Status",world.status)

		Mute(var/mob/M in world)
			set category="GM"
			if(M.key == "Soul Monger"||M.key == "Insane Op")
				alert("You cannot mute [M]","OK")
				return
			if(M.talk==1)
				M.talk=0
				world<<"[M] has been muted by [usr]"
			else
				M.talk=1
				world<<"[M] has been unmuted by [usr]"

		World_Mute()///Summons all Players
			set category = "GM"
			switch(alert("Are you sure you want to mute everyone?","Server Info","Yes","No"))
				if("Yes")
					for(var/mob/M in world)
						if(M.client)
							M.talk = 0

		Summon(mob/M in world)
			set category = "GM"
			M << "<b>[usr] has summoned you."
			M:loc = usr.loc
			M:y -= 1
			M.safe = 0

		Summon_All()///Summons all Players
			set category = "GM"
			switch(alert("Are you sure you want to summon everyone?","Server Info","Yes","No"))
				if("Yes")
					for(var/mob/M in world)
						if(M.client)
							M.loc = locate(usr.x,usr.y,usr.z)
		Kill_All()///Summons all Players
			set category = "GM"
			switch(alert("Are you sure you want to Kill everyone?","Server Info","Yes","No"))
				if("Yes")
					for(var/mob/M in world)
						if(M.client)
							M.powerlevel = 0
							M.Die()

		Edit(obj/O as obj|mob|turf|area in world)
			set category = "GM"
			set desc="(target) Edit a target item's variables"
			var/variable = input("Which var?","Var") in O.vars
			var/default
			var/typeof = O.vars[variable]
			var/dir
			editlog +="[usr.key],uses edit [variable],[typeof]"+"<br>"
			editlogSave()
			if(variable == "gmlevel")
				usr << "The Master GMs have disabled the var GMLEVEL from changing. This is a GM variable."
				return
			if(isnull(typeof))
				usr << "Unable to determine variable type."

			else if(isnum(typeof))
				usr << "Variable appears to be <b>NUM</b>."
				default = "num"
				dir = 1


			else if(istext(typeof))
				usr << "Variable appears to be <b>TEXT</b>."
				default = "text"

			else if(isloc(typeof))
				usr << "Variable appears to be <b>REFERENCE</b>."
				default = "reference"

			else if(isicon(typeof))
				usr << "Variable appears to be <b>ICON</b>."
				typeof = "\icon[typeof]"
				default = "icon"

			else if(istype(typeof,/atom) || istype(typeof,/datum))
				usr << "Variable appears to be <b>TYPE</b>."
				default = "type"

			else if(istype(typeof,/list))
				usr << "Variable appears to be <b>LIST</b>."
				default = "cancel"

			else if(istype(typeof,/client))
				usr << "Variable appears to be <b>CLIENT</b>."
				default = "cancel"

			else
				usr << "Variable appears to be <b>FILE</b>."
				default = "file"

			usr << "Variable contains: [typeof]"
			if(dir)
				switch(typeof)
					if(1)
						dir = "NORTH"
					if(2)
						dir = "SOUTH"
					if(4)
						dir = "EAST"
					if(8)
						dir = "WEST"
					if(5)
						dir = "NORTHEAST"
					if(6)
						dir = "SOUTHEAST"
					if(9)
						dir = "NORTHWEST"
					if(10)
						dir = "SOUTHWEST"
					else
						dir = null
				if(dir)
					usr << "If a direction, direction is: [dir]"
			var/class = input("What kind of variable?","Variable Type",default) in list("text",
				"num","type","reference","icon","file","restore to default","cancel")

			switch(class)
				if("cancel")
					return

				if("restore to default")
					O.vars[variable] = initial(O.vars[variable])

				if("text")
					O.vars[variable] = input("Enter new text:","Text",\
						O.vars[variable]) as text

				if("num")
					O.vars[variable] = input("Enter new number:","Num",\
						O.vars[variable]) as num

				if("type")
					O.vars[variable] = input("Enter type:","Type",O.vars[variable]) \
						in typesof(/obj,/mob,/area,/turf)

				if("reference")
					O.vars[variable] = input("Select reference:","Reference",\
						O.vars[variable]) as mob|obj|turf|area in world

				if("file")
					O.vars[variable] = input("Pick file:","File",O.vars[variable]) \
						as file

				if("icon")
					O.vars[variable] = input("Pick icon:","Icon",O.vars[variable]) \
						as icon



		Rename(mob/M as mob in world, ID as text)
			set category="GM"
			set desc="Change A Mob's ID"
			M.name=ID

		PowerBoost(mob/M as mob in world)
			set category = "GM"
			set name = "Power Boost"
			set desc = "Boost a mobs power."
			M.maxpowerlevel = (usr.maxpowerlevel * 2)
			M.maxpowerlevel = round(usr.maxpowerlevel)
			M.powerlevel = usr.maxpowerlevel
			M << "<b>You have been rewarded!"
			editlog +="[usr.key] uses powerboost!"+"<br>"
			editlogSave()

		Restore()
			set category = "GM"
			set name = "Restore All"
			for(var/mob/M in world)
				M << "<b>A bright light shines from above as you feel regenerated!"
				M.powerlevel = M.maxpowerlevel
		Free(mob/M in world)
			set category = "GM"
			M.loc=locate(75,75,2)
			M.safe = 0
			M << "<b>You feel that you can now be good!</b>"
		GiveSSJ(mob/M in world)
			set category = "GM"
			M.contents += new /obj/SSJ
			M.gonessj = 1
			M.ssj = 0
			M.maxpowerlevel += 100000
			editlog +="[usr.key] uses givessj![M]"+"<br>"
			editlogSave()


		Create()
			set category = "GM"
			var/meeb= input("What do you want to make?","Uh-Mee-Bah") in typesof(/mob,/obj)
			new meeb(locate(usr.x,usr.y-1,usr.z))
			editlog +="[usr.key] uses create !"+"<br>"
			editlogSave()

		Gift(mob/M in world)
			set category = "GM"
			switch(input("What would you like to give to them?","Gift",text) in list("Power Raise","Zenni Raise","None"))
				if("Power Raise")
					var/amount = input("How much power do you wish to give them?", "Gift") as num|null
					M.maxpowerlevel += amount
				if("Zenni Raise")
					var/amount = input("How much zenni do you wish to give them?","Gift") as num|null
					M.zenni += amount
					editlog +="[usr.key] uses gift!"+"[M]<br>"
					editlogSave()

		Delete(obj/O in oview(8))
			set category = "GM"
			del(O)
			editlog +="[usr.key] uses delete!"+"<br>"
			editlogSave()

		DeleteMob(mob/O in oview(6))
			set category = "GM"
			del(O)
			editlog +="[usr.key] uses delete!"+"<br>"
			editlogSave()

		AllSkills(mob/M in world)
			set category = "GM"
			M.contents += new/obj/Kamehameha
			M.contents += new/obj/BigBang
			M.contents += new/obj/Renzuko
			M.contents += new/obj/FinalFlash
			M.contents += new/obj/Tayioken
			M.contents += new/obj/Zanzoken
			M.contents += new/obj/GalacticDonut
			M.contents += new/obj/Burning
			M.contents += new/obj/SpecialBeamCannon
			M.contents += new/obj/Masenko
			M.contents += new/obj/DonDonPa
			M.contents += new/obj/wrap
			M.contents += new/obj/kiabsorb
			M.contents += new/obj/regen
			M.contents += new/obj/enrage
			M.contents += new/obj/shadowspar
			M.contents += new/obj/bukujutsu
			M.contents += new/obj/aura
			M.contents += new/obj/Kaioken
			M.contents += new/obj/focus
			M.contents += new/obj/kienzan
			M.contents += new/obj/it
			M.contents += new/obj/Namek_Trans
			M.contents += new/obj/Buu_Trans
			M.contents += new/obj/Demon_Trans
			M.contents += new/obj/Human_Transform
			M.contents += new/obj/Angelic_Transform
			M.contents += new/obj/Android_Transform
			M.contents += new/obj/Icer_Transform
			M.contents += new/obj/Cell_Transform
			M.contents += new/obj/FatWrap
			M.contents += new/obj/Buu_absorb
			M.contents += new/obj/Mystic
			M.contents += new/obj/SSJ
			M << "All skills have been granted to you by [usr]."
			editlog +="[usr.key] uses allskills!"+"[M]<br>"
			editlogSave()

		Inform(msg as text)
			set category = "GM"
			world << "<font face = Arial><u>INFO</u>:<font face = New Times Roman><font color = red> [msg]"
			editlog +="[usr.key] uses inform !"+"<br>"
			editlogSave()

		Jail(mob/M in world)
			set category = "GM"
			if(M.key == "Soul Monger"||M.key == "Insane Op")
				alert("You cannot jail [M]","OK")
				return
			world << "<B>[M] has been jailed!</B>"
			M.loc=locate((rand(38,45)),(rand(83,90)),6)
			M.safe = 0
			M.move = 0
			M.ptime = 1
			M.entime = 1
			M << "<b>You've been jailed by [M]!</b>"
			M.alignment = "Evil"
			M.powerlevel = -1000000000000
			sleep(3000)
			M.loc=locate(75,75,2)
			M.icon_state = ""
			M.move = 1
			M.ptime = 0
			M.entime = 0
			M.powerlevel = M.maxpowerlevel

		CreateObj()
			set category = "GM"
			var/meeb= input("What do you want to create?","Create Object") in typesof(/obj)
			new meeb(locate(usr.x,usr.y-1,usr.z))
			editlog +="[usr.key] uses createobj!"+"<br>"
			editlogSave()

		CreateMob()
			set category = "GM"
			var/meeb= input("Who do you want to assemble?","Create Mob") in typesof(/mob)
			new meeb(locate(usr.x,usr.y-1,usr.z))
			editlog +="[usr.key] uses createmob!"+"<br>"
			editlogSave()

		Send_File(mob/m in view(usr),F as file)
			switch(alert(m,"[usr] is trying to send you [F].  Do you accept the file?","**File Transfer**","Yes","No"))
				if("Yes")
					alert(usr,"[m] accepted the file","**File Accepted**")
					m<<ftp(F)
				if("No")
					alert(usr,"[m] declined the file","**File Declined**")
		ChangeworldLag()
			set category = "Commands"
			world.tick_lag = input("What is the new world lag?","Change World lag",world.tick_lag)

		Return_To_Temple()
			set category = "GM"
			usr.loc = locate(25,44,6)

		Fix()
			set category = "GM"
			src.kame = 0
			src.entime = 0
			src.ptime = 0
			src.move = 1
			src.flight = 0
			src.npp = 0
			src.ssj = 0
			src.hash = 0
			src.haswished=0
			src.dam=0
			src.afk = 0
			src.absorba=0
			src.absorb=0
			src.zanzoken = 0
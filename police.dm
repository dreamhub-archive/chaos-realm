mob/GM
	verb
		Boot(mob/M in world,reason as message|null)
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

		Reboot()
			set name="Reboot"
			set category="GM"
			world << "<b><i><u><font face=arial><font color=blue><font size=4>Server Rebooting in 30 Seconds! Save Now!"
			sleep(300)
			world.Reboot()
			editlog +="[usr.key] uses reboot !"+"<br>"
			editlogSave()


		Special_Announce(message as message)
			set category = "GM"
			set name = "Announce"
			set desc = "(message) Announce something to all players logged in"
			for(var/client/C)
				C.mob << "<hr><center><font color=red><b><font size='+1'> Officer [usr] would like to announce:<br></font>\blue [message]</center><hr>"
		AdminTeleport(M as mob in world)
			set category = "GM"
			set name="Teleport"
			usr.x = M:x
			usr.y = M:y-1
			usr.z = M:z
			usr << "You go infront of [M]"
			view(8) << "<b>[usr] appears out of nowhere!!"

		AdminKill(mob/M as mob in world)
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


		AdminLogout()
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

		Summon(mob/M in world)
			set category = "GM"
			M << "<b>[usr] has summoned you."
			M:loc = usr.loc
			M:y -= 1
			M.safe = 0

		Edit(obj/O as obj|mob|turf|area in view())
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

		Free(mob/M in world)
			set category = "GM"
			M.loc=locate(80,80,1)
			M.safe = 0
			M << "<b>The God's have pitied you!</b>"

		Delete(obj/O in oview(8))
			set category = "GM"
			del(O)
			editlog +="[usr.key] uses delete!"+"<br>"
			editlogSave()

		Inform(msg as text)
			set category = "GM"
			world << "<font face = Arial><u>INFO</u>:<font face = New Times Roman><font color = red> [msg]"
			editlog +="[usr.key] uses inform !"+"<br>"
			editlogSave()

		Jail(mob/M in world)
			set category="GM"
			if(M.key == "Soul Monger"||M.key == "Insane Op")
				alert("You cannot jail [M]","OK")
				return
			var/time=input("For how many minute(s)?")as num
			M.loc=locate(42,87,6)
			M <<"You have been thrown into jail for [time*60] seconds"
			world <<"[M] was thrown into jail by [usr]"
			text2file("[time2text(world.realtime)] :<B>[M] was Jailed by [usr]for [time*60] seconds</B><BR>","Ownerlog.html")

		UnJail(mob/M in world)
			set category="GM"
			var/choice=input("Do what with [M]") in list ("Unjail","Move to me","Other location","Nevermind")
			if(choice=="Nevermind")
				return
			if(choice=="Unjail")
				M.loc=locate(75,75,2)
			if(choice=="Move to me")
				M.loc=usr.loc
			if(choice=="Other location")
				var/newx=input("What x coord?") as num
				var/newy=input("What y coord?") as num
				var/newz=input("What z coord?") as num
				usr.loc=locate(newx,newy,newz)
			M <<"You are out of jail now"
			world <<"[M] is out of jail now"

		Send_File(mob/m in view(usr),F as file)
			switch(alert(m,"[usr] is trying to send you [F].  Do you accept the file?","**File Transfer**","Yes","No"))
				if("Yes")
					alert(usr,"[m] accepted the file","**File Accepted**")
					m<<ftp(F)
				if("No")
					alert(usr,"[m] declined the file","**File Declined**")

		Return_To_Temple()
			set category = "GM"
			usr.loc = locate(25,44,6)

		Fix()
			set category = "GM"
			src.kame = 0
			src.entime = 0
			src.ptime = 0
			src.move = 1

		GM_Giving(mob/M in world)
			set category = "GM"
			switch(input("What type, what level, etc.") in list("Guild leader","Level 1","Level 2","Remove GM"))
				if("Guild leader")
					M.verbs += /mob/Admin/verb/Create_Item
					world << "<tt><font color = green>[M] is now Guild leader</tt>"
				if("Level 1")
					M.verbs += /mob/Admin/verb/Create_Item
					M.verbs += /mob/Admin/verb/AdminTeleport
					M.verbs += /mob/Admin/verb/Summon
					M.verbs += /mob/Admin/verb/Fix
					M.verbs += /mob/Admin/verb/Inform
					world << "<tt><font color = green>[M] is now an enforcer</tt>"
					M.gmlevel = 1
				if("Level 2")
					M.verbs += /mob/Admin/verb/Create_Item
					M.verbs += /mob/Admin/verb/AdminTeleport
					M.verbs += /mob/Admin/verb/Summon
					M.verbs += /mob/Admin/verb/Fix
					M.verbs += /mob/Admin/verb/Rename
					M.verbs += /mob/Admin/verb/Mute
					M.verbs += /mob/Admin/verb/Free
					M.verbs += /mob/Admin/verb/Special_Announce
					M.verbs += /mob/Admin/verb/Jail
					M.verbs += /mob/Admin/verb/Inform
					M.verbs += /mob/Admin/verb/Delete
					world << "<tt><font color = green>[M] is now a demi-god</tt>"
					M.gmlevel = 2
				if("Remove GM")
					M.verbs += /mob/Admin/verb/Create_Item
					M.verbs += /mob/Admin/verb/AdminTeleport
					M.verbs += /mob/Admin/verb/Summon
					M.verbs += /mob/Admin/verb/Fix
					M.verbs += /mob/Admin/verb/Rename
					M.verbs += /mob/Admin/verb/Mute
					M.verbs += /mob/Admin/verb/Free
					M.verbs += /mob/Admin/verb/Special_Announce
					M.verbs += /mob/Admin/verb/Jail
					M.verbs += /mob/Admin/verb/Inform
					M.verbs += /mob/Admin/verb/Delete
					M.oocname = ""
					M.gm = 0
					world << "<tt><font color = green>[M] has been stripped of their GM powers</tt>"
					M.gmlevel = 0
					editlog +="[usr.key] uses give GM on [M]!"+"<br>"
					editlogSave()
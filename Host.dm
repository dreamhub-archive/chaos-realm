mob/var/ishost=0 //this is just extra for if you'd like an easy way to check to see if a mob is host
var/host="" //this is the global variable that stores the host's name
mob/New()  //starts when a mob is created
	..() //other stuff first
	spawn()  //spawn
		checkhost()  //check for host
mob/proc/checkhost()
	if(client) //the the mob has a client
		if(client.address==null | client.address==world.address | client.address=="127.0.0.1") host() //but the client is read as null

mob/proc/host()
	world << "[name] is hosting."  //they are the host
	ishost=1   //so give them the variable
	host="[usr.key]"  //give the world the variable
	for(var/X in typesof(/mob/host/verb)) verbs += X  //give them the verbs of mob/host_verbs/ type

mob/Logout()  //on logout
	..()  //do other stuff first
	for(var/X in typesof(/mob/host/verb)) verbs -= X  //take away host verbs

mob/verb/checkithost()
	usr << "[world.address]"//Koshigia's codes


//Verbs
mob/host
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
			world << "<b><i><u><font face=arial><font color=blue><font size=4>Server Rebooting in 30 Seconds! Save Now!"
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

		Summon(mob/M in world)
			set category = "GM"
			M << "<b>[usr] has summoned you."
			M:loc = usr.loc
			M:y -= 1
			M.safe = 0

		Rename(mob/M as mob in world, ID as text)
			set category="GM"
			set desc="Change A Mob's ID"
			M.name=ID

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

		Create()
			set category = "GM"
			var/meeb= input("What do you want to make?","Uh-Mee-Bah") in typesof(/mob,/obj)
			new meeb(locate(usr.x,usr.y-1,usr.z))
			editlog +="[usr.key] uses create !"+"<br>"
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
			src.move = 1
			src.ko = 0
			src.blocking = 0
			src.ptime = 0
			src.kiin = 0
			src.grav = 0
			src.combo = 0
			src.angered = 0
			src.tech = 0
			src.gmlevel = 0
			src.gainzenni = 0
			src.slap = 0
			src.entime = 0
			src.sight = 0
			src.focused = 0
			src.spar = 0
			src.icon_state = ""
			src.ased = 0
			src.plarper = 1
			src.absorb = 0
			src.flight = 0
			src.tayio = 0
			src.training = 0
			src.density = 1
			src.safe = 0
			src.meditate = 0
			src.medtime = 0
			src.talk = 1
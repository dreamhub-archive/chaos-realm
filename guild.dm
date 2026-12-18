var/guilds=new/list()
mob/var/guild=""
mob/var/invitable=0
mob/verb
	List_Guilds()
		set category="Guild"
		if("GM" in guilds)
			sleep(1)
		else
			var/savefile/C = new ("Guilds.sav")
			C["guilds"] >> guilds
			if("GM" in guilds)
				sleep(1)
			else
				guilds=new/list()
				guilds+="GM"
		usr<<"<b>Guilds:"
		var/online=0
		for(var/T in guilds)
			for(var/mob/M in world)
				if(M.guild==T)
					online+=1
			usr<<"[T] - Members Online:[online]"
			online=0
		var/savefile/X = new ("Guilds.sav")
		X["guilds"] << guilds
mob/verb
	Create_Guild()
		set category="Guild"
		if(usr.guild==""&&usr.guildname=="")
			if(usr.zenni>=200000)
				if("GM" in guilds)
					sleep(1)
				else
					var/savefile/C = new ("Guilds.sav")
					C["guilds"] >> guilds
					if("GM" in guilds)
						sleep(1)
					else
						guilds=new/list()
						guilds+="GM"
				var/newguild=input("What is the name of your new guild","Create Guild","None")as text
				switch(alert(usr,"Create [newguild]?","Guild Notice","Yes","No"))
					if("Yes")
						for(var/T in guilds)
							if(newguild==T)
								alert(usr,"Sorry that name is already taken","Guild Notice","Darn")
								return
						usr.guild=newguild
						usr.guildname=usr.guild
						usr.invitable=1
						guilds+=newguild
						var/savefile/X = new ("Guilds.sav")
						X["guilds"] << guilds
						usr.client.SaveMob()
						usr.zenni-=200000
						alert(usr,"Successful Guild Creation!","Guild Notice","Done")
						return
			else
				usr<<"It costs 200000 zenni to create a guild!"
		else
			usr<<"You're already in a guild"

	Leave_Guild()
		set category="Guild"
		if(usr.guild=="")
			alert(usr,"You aren't in a guild","Guild Notice","Oh")
		else
			switch(alert(usr,"Leave [usr.guild]?","Leave Guild","Yes","No"))
				if("Yes")
					if(usr.invitable==1)
						if(usr.guild=="Desert Bandits")
							usr<<"The GM Guild must stay on the Guild List!!"
						else
							guilds-=usr.guild
							guildname-=usr.guildname
							alert(usr,"Guild Removed From List","Remove Guild","OK")
					usr.guild=""
					usr.guildname=""
					usr.invitable=0
					alert(usr,"Guild Left!","Leave Guild","OK")
					usr.client.SaveMob()
					var/savefile/X = new ("Guilds.sav")
					X["guilds"] << guilds
	Invite(var/mob/M in world)
		set category="Guild"
		if(M.key)
			if(usr.invitable==1)
				if(M.guild==""&&M.guildname=="")
					usr<<"invite sent to [M]"
					switch(alert(M,"[usr] has invited you to join [usr.guildname]","Guild Invite","Join","Decline"))
						if("Join")
							M.guild=usr.guild
							M.guildname=usr.guildname
							M.guildrank="Member"
							alert(usr,"[M] has joined your guild","Guild Notice","OK")
						if("Decline")
							alert(usr,"[M] declined your invite","Guild Notice","Darn")
				else
					usr<<"[M] is already in [M.guild]"
			else
				usr<<"You dont have authorization to use this command"
				usr<<"This command is reserved for Guild Leaders"
		else
			usr<<"You cant invite NPCs to join your guild!"
	Guild_Chat(t as text)
		set category="Guild"
		var/sentto=0
		if(usr.guild=="")
			usr<<"You arent in a guild!"
		else
			for(var/mob/M in world)
				if(M.guild==usr.guild)
					sentto+=1
					t=copytext(t,1,500)
					M<<"<b>[usr] Guild says:</b> [html_encode(t)]"
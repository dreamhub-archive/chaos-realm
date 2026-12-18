client
	script = "<STYLE>BODY {background: black; color: white} BIG IMG.icon {width: 24px; height: 24px}</STYLE>"

world
	hub = "Soul Monger.Chaos Realm"
	view = 8
	tick_lag = 3
	loop_checks = 1
	turf=/turf/grass
	name = "Chaos Realm"
	status = "Version 2.0 Beta"


world/New()

world/New()
	spawn() Dorepop()//starts the proc when the world is created
	..()

proc/Dorepop()
	world.Repop()//does the actual repop
	spawn(3000) Dorepop()
world
	New()
		Rebootcycle()

proc/Rebootcycle()
	set background = 1
	world << "<b><u><font face=arial><font color=blue><font size=3>Reboot in 2 hours."
	sleep(36000)
	world << "<b><u><font face=arial><font color=blue><font size=3>Reboot in 1 hour."
	sleep(32700)
	world << "<b><u><font face=arial><font color=blue><font size=3>Reboot in 5 minutes."
	sleep (3000)
	world << "<b><u><font face=arial><font color=blue><font size=3>Reboot in 30 seconds, save now!"
	sleep(200)
	world << "<b><u><font face=arial><font color=red><font size=3>Reboot in 10 seconds, save now!"
	sleep(100)
	world.Reboot()

client
	verb
		Save()
			set category = "Communication"
			usr << "Saving Character..."
			SaveMob()


mob/var
	lvl = 1 // starting lvl
	expn = 1000 // How much exp needed for next lvl?


mob/proc/levelcheck()
	if(usr.exp>=usr.expn)
		usr.exp=0
		usr.expn = usr.expn + 50
		usr.level+=1
		var/powerlevelplus=(rand(2,4)*rand(30,45)*usr.level)
		var/punchstrengthplus=(rand(25,30))
		var/kickstrengthplus=(rand(25,30))
		var/defenseplus=(rand(25,30)*usr.level)
		usr.punchstrength+=punchstrengthplus
		usr.kickstrength+=kickstrengthplus
		usr.defense+=defenseplus
		usr.maxpowerlevel+=powerlevelplus
		usr<<"<b><font color=green>You have reached level [src.level]!"
		usr.FlightLearn()
		usr.AuraTechLearn()
		usr.FocusLearn()
		usr.AuraMake()

//Hair
obj
	ki
		icon = 'skills.dmi'
		icon_state = "ki"
		layer = MOB_LAYER + 99
obj
	kihit
		icon = 'skills.dmi'
		icon_state = "kihit"
		layer = MOB_LAYER + 99



var/const/trans = {"
<font color=red>
<font color=yellow><center><B>Rules</B><br></center>
<font color=white>(1) No killing players when they're on Snake Way, Kaio planet, Hell, or Newb Land<br>
(2) No killing in gyms<br>
(3) <B>No asking for GM powers</B><br>
(4) No asking for power boosts or zenni<br>
(5) No spamming<br>
(6) <B>No DB/Z/GT names, unless HTML is included</B><br>
(7) <B>No fusing with GMs</B><br>
(8) Gym killing is allowed, but not suggested<br>
<br>
<font color=yellow>Soul Monger (Owner)<br>
InsaneOp (MGM/Icons/Codes)<br>
CodenameGordon (GM/Host)<br>
Hero99 (GM/Host)<br>
Dohjrjr (GM)<br>
Robbie Hewitt (GM)<br>
Immortal Ghost (GM)<br>
Norris (GM)<br>
Rajin_707 (GM)<br>
Yanico J.R (GM)<br>
Gotunks2211 (GM)<br><br>
<html>
<head><title><font color=green>Transformations</title></head><body>
<body bgcolor="black" text="green">
<font color=green><center><B><H1>Dragon Ball<br>Chaos Realm<br>Transformations</H1></B><p><H3><br>
-Saiyans-<br>
~Super Saiyan~<br>
--Enrage + 800,000 PL, 20 Knowledge--<br>
~Ultra Super Saiyan~<br>
--Transform + 2,500,000 PL, 40 Knowledge--<br>
~Super Saiyan 2~<br>
--Transform + 5,000,000 PL, 60 Knowledge--<br>
~Super Saiyan 3~<br>
--Transform + 10,000,000 PL, 80 Knowledge--<br>
~Super Saiyan 4~<br>
--Transform + 100,000,000 PL--<p><br>

-Namek-<bu>
~Talk to Nail~<br>
--1,000,000 PL & level 100 talk to nail--<br>

-Android-<br>
~Super Android~<br>
--Transform + 10 chips + 300,000 PL--<p><br>

-Icer-<bu><br>
~Form 2~<br>
--Transform + 100,000 PL--<br>
~Form 3~<br>
--Transform + 500,000 PL--<br>
~Form 4~<br>
--Transform + 1,000,000 PL--<p><br>

-Bio-Android (Cell Type)-<br>
~Form 2~<br>
--Transform + 500,000 PL and absorb someone<br>
~Form 3~<br>
--Transform + 2,500,000 PL--<p><br>

-Human-<br>
~Earth Warrior~<br>
--talk to Yamcha level 100 + 300,000 pl, 15 Knowledge--<p><br>

-Demon-
~Stage 2~<br>
--talk to demon trainer in HBTC @ lvl 100 + 1,000,000 PL--<br>
~Stage 3~<br>
In stage 2, Transform + 10,000,000 PL<br>
~Stage 4~<br>
In stage 3, Transform + 1,000,000,000 PL<br>

-Buu-<br>
~Evil~<br>
--talk to buu teacher in HBTC @ lvl 100 + 1,000,000 PL--<br>
~Super~<br>
--5,000,000 PL--<br>

-Angelic-<br>
~Angel~<br>
--talk to angle teacher on Kinjin's planet @ 300,000 PL + 100 Knowledge--<br>
</body></html>"}

mob
	verb
		Stop_Music()
			set category = "Communication"
			usr << sound(null)
mob
	verb
		Turn()//Changes the direction of the players icon
			set category = "Commands"
			switch(input("Which way to face?", text) in list ("North","East","South","West"))
				if("North")
					usr.dir = 1
				if("South")
					usr.dir = 2
				if("East")
					usr.dir = 4
				if("West")
					usr.dir = 8

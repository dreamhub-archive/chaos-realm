area
	completeblock
		Enter()
			return
turf
	name = ""
turf
	var
		ack
turf
	computers
		icon = 'Atm.dmi'
		density = 1
		Click()
			if(src in view(1))
				switch(input("What do you wish to do?") in list("View Website","Edit Corner"))
					if("View Website")
						return
					if("Edit Corner")
						usr.corner = input(usr,"What do you wish to write in your corner. You may use HTML (<br> and <p> to skip lines)","Corner Edit",usr.corner) as message
			else
				usr << "You must stand in front of the ATM to use it!"
	sfac
		icon = 'sfac.bmp'
		density = 1
	redblue
		icon = 'turfs.dmi'
		icon_state = "redblue"
	flag
		icon = 'turfs6.dmi'
		icon_state = "flag"
		density = 1
		verb
			Salute()
				set category = "Extra"
				set src in oview(1)
				view(8) << "<font color = red>[usr]<font color = white> salutes</font color = blue> to<font color = red> the <font color = white>American<font color = blue> flag<font color = white>."
	nofly
		Enter()
			usr.flight = 0
			usr.density = 1
			usr.icon_state = ""
			return 1
	pole
		icon = 'turfs.dmi'
		icon_state = "pole"
		density = 1
		verb
			Salute()
				set category = "Extra"
				view(8) << "<font color = red>[usr]<font color = white> salutes</font color = blue> to<font color = red> the <font color = white>American<font color = blue> flag<font color = white>."
	grass
		icon = 'turfs.dmi'
		icon_state = "grass"
		density = 0
	vines
		icon = 'turfs8.dmi'
		icon_state = "vines"
	rain
		icon = 'turfs8.dmi'
		icon_state = "rain"
		layer = MOB_LAYER + 999999
	wake
		icon = 'turfs8.dmi'
		icon_state = "wake"
	dark
		icon = 'turfs.dmi'
		icon_state = "dark"
		layer = MOB_LAYER + 999999
	dark1
		icon = 'turfs.dmi'
		icon_state = "dark1"
		layer = MOB_LAYER + 999999
	dark2
		icon = 'turfs.dmi'
		icon_state = "dark2"
		layer = MOB_LAYER + 999999
	dark3
		icon = 'turfs.dmi'
		icon_state = "dark3"
		layer = MOB_LAYER + 999999
	dark4
		icon = 'turfs.dmi'
		icon_state = "dark4"
		layer = MOB_LAYER + 999999
	buildingtop
		icon = 'turfs.dmi'
		icon_state = "buildingtop"
		density = 1
	Moon
		icon = 'turfs8.dmi'
		icon_state = "moon"
		density = 1
	rock3
		icon = 'turfs8.dmi'
		icon_state = "rock"
		density = 1
	rock4
		icon = 'turfs8.dmi'
		icon_state = "rock2"
		density = 1
	icestand
		icon = 'turfs8.dmi'
		icon_state = "icestand"
		density = 1
	CapsuleCorp
		icon = 'turfs8.dmi'
		icon_state = "CapsuleCorp"
		density = 1
	Static_Tv
		icon = 'turfs8.dmi'
		icon_state = "Static Tv"
		density = 1
	Blank_Tv
		icon = 'turfs8.dmi'
		icon_state = "Blank Tv"
		density = 1
	Bridge1
		icon = 'turfs7.dmi'
		icon_state = "bridge1"
		density = 1
	Bridge2
		icon = 'turfs7.dmi'
		icon_state = "bridge2"
		density = 1
	Bridge3
		icon = 'turfs7.dmi'
		icon_state = "bridge3"
		density = 1
	Bridge4
		icon = 'turfs7.dmi'
		icon_state = "bridge4"
		density = 1
	Bridge
		icon = 'turfs7.dmi'
		icon_state = "bridge"
	King_Kais_House
		icon = 'kingkaihouse.bmp'
		icon_state = "0,0"
		density = 1
	PoposFlowers
		icon = 'turfs6.dmi'
		icon_state = "popoflowers"
		density = 1
	White_Tile
		icon = 'turfs7.dmi'
		icon_state = "white tile"
		density = 0
	Red
		icon = 'turfs.dmi'
		icon_state = "red"
		density = 1
	Red_
		icon = 'turfs.dmi'
		icon_state = "red1"
		density = 1
	Red__
		icon = 'turfs.dmi'
		icon_state = "red2"
		density = 1
	Pillar_Bottom
		icon = 'turfs6.dmi'
		icon_state = "bpillar"
		density = 1
	Pillar
		icon = 'turfs6.dmi'
		icon_state = "mpillar"
		density = 0
		Entered()
			if(usr.flight==1)
				src.layer=TURF_LAYER
			else
				src.layer=MOB_LAYER+5
	Pillar_Top
		icon = 'turfs6.dmi'
		icon_state = "tpillar"
		density = 0
		Entered()
			if(usr.flight==1)
				src.layer=TURF_LAYER
			else
				src.layer=MOB_LAYER+5
	Tree
		icon = 'turfs.dmi'
		icon_state = "treeb"
		density = 1
	Big_Tree
		icon = 'turfs.dmi'
		icon_state = "tree1"
		density = 1
	Big_Tree_
		icon = 'turfs.dmi'
		icon_state = "tree2"
		density = 1
	Big_Tree__
		icon = 'turfs.dmi'
		icon_state = "tree3"
		density = 1
		layer = MOB_LAYER + 99999
	Big_Tree___
		icon = 'turfs.dmi'
		icon_state = "tree4"
		density = 1
		layer = MOB_LAYER + 99999
	Wall
		icon = 'turfs7.dmi'
		icon_state = "wall"
		density = 1
	Wall1
		icon = 'turfs7.dmi'
		icon_state = "wall1"
		density = 1
	Wall2
		icon = 'turfs7.dmi'
		icon_state = "wall2"
		density = 1
	Wall3
		icon = 'turfs7.dmi'
		icon_state = "wall3"
		density = 1
	Wall4
		icon = 'turfs7.dmi'
		icon_state = "wall4"
		density = 1
	Wall5
		icon = 'turfs7.dmi'
		icon_state = "wall5"
		density = 1
	Wall6
		icon = 'turfs7.dmi'
		icon_state = "wall6"
		density = 1
	Wall7
		icon = 'turfs7.dmi'
		icon_state = "wall7"
		density = 1
	Cliff
		icon = 'turfs7.dmi'
		icon_state = "cliff"
		density = 1
turf // marks this section as a turf part
	wall2// The name of the turf
		icon = 'tiles.dmi' // Which icon file to open
		icon_state = "wall2"  // Which icon state to call
		density = 1//density = 1 means u cant walk over the wall. If it was 0 u can

turf // marks this section as a turf part
	wall3// The name of the turf
		icon = 'tiles.dmi' // Which icon file to open
		icon_state = "wall3"  // Which icon state to call
		density = 1

turf // marks this section as a turf part
	wall4// The name of the turf
		icon = 'tiles.dmi' // Which icon file to open
		icon_state = "wall4"  // Which icon state to call
		density = 1

turf // marks this section as a turf part
	wall5// The name of the turf
		icon = 'tiles.dmi' // Which icon file to open
		icon_state = "wall5"  // Which icon state to call
		density = 1

turf // marks this section as a turf part
	ground1// The name of the turf
		icon = 'tiles.dmi' // Which icon file to open
		icon_state = "ground1"  // Which icon state to call
turf // marks this section as a turf part
	ground2// The name of the turf
		icon = 'tiles.dmi' // Which icon file to open
		icon_state = "ground2"  // Which icon state to call
turf // marks this section as a turf part
	ground3// The name of the turf
		icon = 'tiles.dmi' // Which icon file to open
		icon_state = "ground3"  // Which icon state to call
turf // marks this section as a turf part
	ground4// The name of the turf
		icon = 'tiles.dmi' // Which icon file to open
		icon_state = "ground4"  // Which icon state to call
turf // marks this section as a turf part
	ground9// The name of the turf
		icon = 'tiles.dmi' // Which icon file to open
		icon_state = "ground9"  // Which icon state to call
turf // marks this section as a turf part
	wall6// The name of the turf
		icon = 'tiles.dmi' // Which icon file to open
		icon_state = "wall6"  // Which icon state to call
		density = 1

turf // marks this section as a turf part
	wall7// The name of the turf
		icon = 'tiles.dmi' // Which icon file to open
		icon_state = "wall7"  // Which icon state to call

turf // marks this section as a turf part
	wall1// The name of the turf
		icon = 'tiles.dmi' // Which icon file to open
		icon_state = "wall1"  // Which icon state to call

turf // marks this section as a turf part
	stone// The name of the turf
		icon = 'tiles.dmi' // Which icon file to open
		icon_state = "stone"  // Which icon state to call

turf // marks this section as a turf part
	ground// The name of the turf
		icon = 'tiles.dmi' // Which icon file to open
		icon_state = "ground"  // Which icon state to call

	kower1
		icon = 'turfs.dmi'
		icon_state = "ktower1"
		density = 1
	kower2
		icon = 'turfs.dmi'
		icon_state = "ktower2"
		density = 1
	kower3
		icon = 'turfs.dmi'
		icon_state = "ktower3"
		density = 1
	kower4
		icon = 'turfs.dmi'
		icon_state = "ktower4"
		density = 1
	kower5
		icon = 'turfs.dmi'
		icon_state = "ktower5"
		density = 1
	kower6
		icon = 'turfs.dmi'
		icon_state = "ktower6"
		density = 1
	kower7
		icon = 'turfs.dmi'
		icon_state = "ktower7"
		density = 1
	kower8
		icon = 'turfs.dmi'
		icon_state = "ktower8"
		density = 1
	kower9
		icon = 'turfs.dmi'
		icon_state = "ktower9"
		density = 1
	kower10
		icon = 'turfs.dmi'
		icon_state = "ktower10"
		density = 1
	kower11
		icon = 'turfs.dmi'
		icon_state = "ktower11"
		density = 1
	kower12
		icon = 'turfs.dmi'
		icon_state = "ktower12"
		density = 1
	kower13
		icon = 'turfs.dmi'
		icon_state = "ktower13"
		density = 1
	kower14
		icon = 'turfs.dmi'
		icon_state = "ktower14"
		density = 1
	kower15
		icon = 'turfs.dmi'
		icon_state = "ktower15"
		density = 1
	kower16
		icon = 'turfs.dmi'
		icon_state = "ktower16"
		density = 1
	kower17
		icon = 'turfs.dmi'
		icon_state = "ktower17"
		density = 1
	kower18
		icon = 'turfs.dmi'
		icon_state = "ktower18"
		density = 1
	kower19
		icon = 'turfs.dmi'
		icon_state = "ktower19"
		density = 1
	kower20
		icon = 'turfs.dmi'
		icon_state = "ktower20"
		density = 1
	kower21
		icon = 'turfs.dmi'
		icon_state = "ktower21"
		density = 1
	kower22
		icon = 'turfs.dmi'
		icon_state = "ktower22"
		density = 1
	kower23
		icon = 'turfs.dmi'
		icon_state = "ktower23"
		density = 1
	kower24
		icon = 'turfs.dmi'
		icon_state = "ktower24"
		density = 1
	rosattile
		icon = 'turfs.dmi'
		icon_state = "rosattile"
		density = 0
	clif
		icon = 'turfs.dmi'
		icon_state = "clif"
		density = 1
	cliff2
		icon = 'turfs.dmi'
		icon_state = "cliff2"
		density = 1
	cliffside1
		icon = 'turfs.dmi'
		icon_state = "cliff-side1"
		density = 1
	cliffside2
		icon = 'turfs.dmi'
		icon_state = "cliff-side2"
		density = 1
	cliffwater
		icon = 'turfs.dmi'
		icon_state = "cliff-water"
		density = 1
	cliffcorner1
		icon = 'turfs.dmi'
		icon_state = "cliff-corner1"
		density = 1
	cliffcorner2
		icon = 'turfs.dmi'
		icon_state = "cliff-corner2"
		density = 1
	cliffcorner3
		icon = 'turfs.dmi'
		icon_state = "cliff-corner3"
		density = 1
	cliffcorner4
		icon = 'turfs.dmi'
		icon_state = "cliff-corner4"
		density = 1
	cliffcorner5
		icon = 'turfs.dmi'
		icon_state = "cliff-corner5"
		density = 1
	cliffcorner6
		icon = 'turfs.dmi'
		icon_state = "cliff-corner6"
		density = 1
	cliffcorner7
		icon = 'turfs.dmi'
		icon_state = "cliff-corner7"
		density = 1
	cliffcorner8
		icon = 'turfs.dmi'
		icon_state = "cliff-corner8"
		density = 1
	cliffcorner9
		icon = 'turfs.dmi'
		icon_state = "cliff-corner9"
		density = 1
	cliffcorner10
		icon = 'turfs.dmi'
		icon_state = "cliff-corner10"
		density = 1
	cliffcorner11
		icon = 'turfs.dmi'
		icon_state = "cliff-corner11"
		density = 1
	cliffcorner12
		icon = 'turfs.dmi'
		icon_state = "cliff-corner12"
		density = 1
	desert
		icon = 'turfs.dmi'
		icon_state = "desert"
		density = 0
	desertcorner1
		icon = 'turfs.dmi'
		icon_state = "desert-corner1"
		density = 1
	desertcorner2
		icon = 'turfs.dmi'
		icon_state = "desert-corner2"
		density = 1
	desertcorner3
		icon = 'turfs.dmi'
		icon_state = "desert-corner3"
		density = 1
	desertcorner4
		icon = 'turfs.dmi'
		icon_state = "desert-corner4"
		density = 1
	desertside1
		icon = 'turfs.dmi'
		icon_state = "desert-side1"
		density = 1
	desertside2
		icon = 'turfs.dmi'
		icon_state = "desert-side2"
		density = 1
	desertside3
		icon = 'turfs.dmi'
		icon_state = "desert-side3"
		density = 1
	desertside4
		icon = 'turfs.dmi'
		icon_state = "desert-side4"
		density = 1
	lookout1
		icon = 'turfs.dmi'
		icon_state = "lookout1"
		density = 0
	lookout2
		icon = 'turfs.dmi'
		icon_state = "lookout2"
		density = 0
	lookout3
		icon = 'turfs.dmi'
		icon_state = "lookout3"
		density = 0
	lookout4
		icon = 'turfs.dmi'
		icon_state = "lookout4"
		density = 0
	lookout5
		icon = 'turfs.dmi'
		icon_state = "lookout5"
		density = 0
	lookout6
		icon = 'turfs.dmi'
		icon_state = "lookout6"
		density = 0
	lookoutpole
		icon = 'turfs.dmi'
		icon_state = "lookout-pole"
		density = 0
	kaiplanet
		icon = 'kaiplanet.dmi'
		icon_state = "kaiplanet"
		density = 1
	earth
		icon = 'turfs6.dmi'
		icon_state = "earth"
	namek
		icon = 'turfs6.dmi'
		icon_state = "namek"
	mountain
		icon = 'turfs.dmi'
		icon_state = "mountain"
		density = 1
	tokaiplanet
		Entered()
			usr.loc=locate(41,7,1)
	waterfall2a
		icon = 'turfs.dmi'
		icon_state = "waterfall2a"
		density = 1
	waterfall2b
		icon = 'turfs.dmi'
		icon_state = "waterfall2b"
		density = 1
	tree1
		icon = 'turfs.dmi'
		icon_state = "tree1"
		density = 1
	tree2
		icon = 'turfs.dmi'
		icon_state = "tree2"
		density = 1
	tree3
		icon = 'turfs.dmi'
		icon_state = "tree3"
		density = 1
	tree4
		icon = 'turfs.dmi'
		icon_state = "tree4"
		density = 1
	treeb
		icon = 'turfs.dmi'
		icon_state = "treeb"
		density = 1
	chair
		icon = 'turfs.dmi'
		icon_state = "chair"
		density = 1
	barrel
		icon = 'turfs.dmi'
		icon_state = "barrel"
		density = 1
	namekgrass
		icon = 'turfs.dmi'
		icon_state = "ngrass"
		density = 0
	space
		icon = 'turfs6.dmi'
		icon_state = "space"
		density = 0
	bed1
		icon = 'turfs.dmi'
		icon_state = "bed1"
		density = 1
	bed2
		icon = 'turfs.dmi'
		icon_state = "bed2"
		density = 1
	brick
		icon = 'turfs.dmi'
		icon_state = "brick"
		density = 1
	brick2
		icon = 'turfs.dmi'
		icon_state = "brick2"
		density = 1
	road1
		icon = 'turfs.dmi'
		icon_state = "road1"
		density = 0
	rock
		icon = 'turfs.dmi'
		icon_state = "rock"
		density = 1
	table1
		icon = 'turfs.dmi'
		icon_state = "table1"
		density = 1
	table2
		icon = 'turfs.dmi'
		icon_state = "table2"
		density = 1
	table3
		icon = 'turfs.dmi'
		icon_state = "table3"
		density = 1
	roof
		icon = 'turfs.dmi'
		icon_state = "roof"
		density = 1
	healingpod1
		icon = 'turfs.dmi'
		icon_state = "healingpod1"
		density = 1
	healingpod2
		icon = 'turfs.dmi'
		icon_state = "healingpod2"
		density = 0
	healingpod3
		icon = 'turfs.dmi'
		icon_state = "healingpod3"
		density = 1
	healingpod4
		icon = 'turfs.dmi'
		icon_state = "healingpod4"
		density = 1
	light1
		icon = 'turfs.dmi'
		icon_state = "clock"
		density = 1
		icon = 'turfs.dmi'
		icon_state = "light1"
		density = 0
		Entered()
			if(usr.flight==1)
				src.layer=TURF_LAYER
			else
				src.layer=MOB_LAYER+5
	light2
		icon = 'turfs.dmi'
		icon_state = "light2"
		density = 0
		Entered()
			if(usr.flight==1)
				src.layer=TURF_LAYER
			else
				src.layer=MOB_LAYER+5
	light3
		icon = 'turfs.dmi'
		icon_state = "light3"
		density = 1
	pot
		icon = 'turfs.dmi'
		icon_state = "pot"
		density = 1
	dresser1
		icon = 'turfs.dmi'
		icon_state = "dresser1"
		density = 1
	dresser2
		icon = 'turfs.dmi'
		icon_state = "dresser2"
		density = 1
	roof2
		icon = 'turfs.dmi'
		icon_state = "roof2"
		density = 1
	laptop
		icon = 'turfs.dmi'
		icon_state = "laptop"
		density = 1
	rock
		icon = 'turfs.dmi'
		icon_state = "rock"
		density = 1
	gba
		icon = 'turfs.dmi'
		icon_state = "gba"
		density = 0
	door
		icon = 'turfs.dmi'
		icon_state = "door"
		density = 0
		Enter()
			usr.loc=locate(75,75,2)
	courtdoor
		icon = 'furniture.dmi'
		icon_state = "doorsouth"
		density = 0
		Enter()
			usr.loc=locate(59,108,5)
	courtdoore
		icon = 'furniture.dmi'
		icon_state = "doorsouth"
		density = 0
		Enter()
			usr.loc=locate(102,186,2)
	well3
		icon = 'furniture.dmi'
		icon_state = "well"
		density = 0
		Enter()
			usr.loc=locate(199,199,6)
			alert("UH OH! You fell in the well!")
	falloffsw
		Enter()
			usr.loc=locate((rand(1,150)),(rand(1,150)),9)
			alert("You fell of snakeway!")
	free2
		icon = '18.dmi'
		icon_state = ""
		density = 0
		Enter()
			usr.loc=locate(75,75,2)
	doorgmexit
		icon = 'furniture.dmi'
		icon_state = ""
		density = 0
		Enter()
			usr.loc=locate(191,195,2)
	budodoor
		icon = 'furniture.dmi'
		icon_state = "doorsouth"
		density = 0
		Enter()
			usr.loc=locate(120,106,5)
	budodoore
		icon = 'furniture.dmi'
		icon_state = "doorsouth"
		density = 0
		Enter()
			usr.loc=locate(47,75,2)
	Gokudoor
		icon = 'turfs.dmi'
		icon_state = "door"
		density = 0
		Enter()
			usr.loc=locate(132,105,1)
	Gerodoor
		icon = 'turfs.dmi'
		icon_state = "cliffopening"
		density = 0
		Enter()
			usr.loc=locate(75,75,11)
	Gerodoorexit
		icon = 'turfs.dmi'
		icon_state = "stairs"
		density = 0
		Enter()
			usr.loc=locate(169,79,2)
	cloud3
		icon = 'turfs.dmi'
		icon_state = "cloud3"
		density = 1
	snakeway2
		icon = 'turfs.dmi'
		icon_state = "snakeway-tile2"
		density = 0
	snakewaybottom
		icon = 'turfs.dmi'
		icon_state = "snakeway-bottom"
		density = 1
	snakewaytop
		icon = 'turfs.dmi'
		icon_state = "snakeway-top"
		density = 1
	snakewayleft
		icon = 'turfs.dmi'
		icon_state = "snakeway-left"
		density = 1
	snakewayright
		icon = 'turfs.dmi'
		icon_state = "snakeway-right"
		density = 1
	snakewaycorner1
		icon = 'turfs.dmi'
		icon_state = "snakeway-corner1"
		density = 1
	snakewaycorner2
		icon = 'turfs.dmi'
		icon_state = "snakeway-corner2"
		density = 1
	snakewaycorner3
		icon = 'turfs.dmi'
		icon_state = "snakeway-corner3"
		density = 1
	snakewaycorner4
		icon = 'turfs.dmi'
		icon_state = "snakeway-corner4"
		density = 1
	buildingside
		icon = 'turfs.dmi'
		icon_state = "buildingside"
		density = 1
	entergm
		icon = 'furniture.dmi'
		icon_state = "well"
		density = 1
		Enter()
			if(usr.gm == 1)
				usr.loc=locate(25,3,6)
				alert("Welcome to the GM Temple.")
				return 1
			else
				usr << "You are not allowed to enter the GM temple!"
				return 0
	saibamachine
		icon = 'turfs.dmi'
		icon_state = "saibameen"
		density = 1
	flowers
		icon = 'turfs.dmi'
		icon_state = "flowers"
	bloodpond
		icon = 'turfs.dmi'
		icon_state = "bloodpond"
		density = 1
	cctop
		icon = 'turfs.dmi'
		icon_state = "cctop"
		density = 1
	ccside
		icon = 'turfs.dmi'
		icon_state = "ccside"
		density = 1
	sparleave
		Enter()
			usr.icon_state = ""
			usr.spar = 0
			return 1
	window
		icon = 'turfs.dmi'
		icon_state = "window"

	ngrass
		icon = 'turfs.dmi'
		icon_state = "ngrass"
	kamehouse1
		icon = 'turfs6.dmi'
		icon_state = "kamehouse1"
		density = 1
	kamehouse2
		icon = 'turfs6.dmi'
		icon_state = "kamehouse2"
		density = 0
	kamehouse3
		icon = 'turfs6.dmi'
		icon_state = "kamehouse3"
		density = 0
	kamehouse4
		icon = 'turfs6.dmi'
		icon_state = "kamehouse4"
		density = 1
	kamehouse5
		icon = 'turfs6.dmi'
		icon_state = "kamehouse5"
		density = 1
	kamehouse6
		icon = 'turfs6.dmi'
		icon_state = "kamehouse6"
		density = 1
	kamehouse7
		icon = 'turfs6.dmi'
		icon_state = "kamehouse7"
		density = 1
	kamehouse8
		icon = 'turfs6.dmi'
		icon_state = "kamehouse8"
		density = 1
	kamehouse9
		icon = 'turfs6.dmi'
		icon_state = "kamehouse9"
		density = 1
	kamehouse10
		icon = 'turfs6.dmi'
		icon_state = "kamehouse10"
		density = 1
	kamehouse11
		icon = 'turfs6.dmi'
		icon_state = "kamehouse11"
		density = 1
	kamehouse12
		icon = 'turfs6.dmi'
		icon_state = "kamehouse12"
		density = 1
	kamehouse13
		icon = 'turfs6.dmi'
		icon_state = "kamehouse13"
		density = 1
	kamehouse14
		icon = 'turfs6.dmi'
		icon_state = "kamehouse14"
		density = 1
	nwater
		icon = 'turfs.dmi'
		icon_state = "nwater"
		density = 1
	stones
		icon = 'turfs.dmi'
		icon_state = "stones"
		density = 0
	water
		icon = 'turfs.dmi'
		icon_state = "water"
		density = 1
	cliff
		icon = 'turfs.dmi'
		icon_state = "cliff"
		density = 1
	tabler
		icon = 'turfs.dmi'
		icon_state = "tabler"
		density = 1
	tablel
		icon = 'turfs.dmi'
		icon_state = "tablel"
		density = 1
	whitefloor
		icon = 'turfs.dmi'
		icon_state = "whitefloor"
		density = 0
	sidewalkn
		icon = 'turfs.dmi'
		icon_state = "sidewalkn"
		density = 0
	sword
		icon = 'turfs.dmi'
		icon_state = "sword"
		density = 0
	sidewalke
		icon = 'turfs.dmi'
		icon_state = "sidewalke"
		density = 0
	sidewalkne
		icon = 'turfs.dmi'
		icon_state = "sidewalkne"
		density = 0
	sidewalknw
		icon = 'turfs.dmi'
		icon_state = "sidewalknw"
		density = 0
	sidewalkse
		icon = 'turfs.dmi'
		icon_state = "sidewalkse"
		density = 0
	sidewalksw
		icon = 'turfs.dmi'
		icon_state = "sidewalksw"
		density = 0
	grayfloor
		icon = 'turfs.dmi'
		icon_state = "grayfloor"
		density = 0
	waterfall
		icon = 'turfs.dmi'
		icon_state = "waterfall"
		density = 1
	chains
		icon = 'mobs.dmi'
		icon_state = "chains"
		density = 1
	cliffopening
		icon = 'turfs.dmi'
		icon_state = "cliffopening"
		density = 0
	cloudtwo
		icon = 'turfs.dmi'
		icon_state = "cloud2"
		density = 1
	sand
		icon = 'turfs.dmi'
		icon_state = "sand"
		density = 0
	sign
		icon = 'turfs7.dmi'
		icon_state="sign"
		density = 1
	title
		icon = 'dragonballtitle2.bmp'
		icon_state="0,0"
		density = 1
	budokai
		icon = 'budokai.bmp'
		icon_state="0,0"
		density = 1
	ketchupislandsign
		icon = 'ketchupisland.bmp'
		density = 1
	crater
		icon = 'crater.bmp'
		density = 0
	maniacktreetop
		icon = 'turfs.dmi'
		icon_state = "maniacktree"
		layer = MOB_LAYER + 99
		density = 0
	maniacktreetrunktop
		icon = 'turfs.dmi'
		icon_state = "maniacktree3"
		layer = MOB_LAYER + 99
		density = 0
	maniacktreetrunk
		icon = 'turfs.dmi'
		icon_state = "maniacktree2"
		layer = MOB_LAYER + 99
		density = 1
	maniacktreebotom
		icon = 'turfs.dmi'
		icon_state = "maniacktree4"
		layer = MOB_LAYER + 99
		density = 1
	maniackgrass
		icon = 'turfs.dmi'
		icon_state = "maniackgrass"
		density = 0
	maniacksign
		icon = 'turfs.dmi'
		icon_state = "maniacksign"
		density = 1
	gokuhouse1
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse1"
		density = 1
	gokuhouse2
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse2"
		density = 1
	gokuhouse3
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse3"
		density = 1
	gokuhouse4
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse4"
		density = 1
	gokuhouse5
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse5"
		density = 1
	gokuhouse6
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse6"
		density = 1
	gokuhouse7
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse7"
		density = 1
	gokuhouse8
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse8"
		density = 1
	gokuhouse9
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse9"
		density = 1
	gokuhouse10
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse10"
		density = 1
	gokuhouse11
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse11"
		density = 1
	gokuhouse12
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse12"
		density = 1
	gokuhouse13
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse13"
		density = 1
	gokuhouse14
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse14"
		density = 1
	gokuhouse15
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse15"
		density = 1
	gokuhouse16
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse16"
		density = 1
	gokuhouse17
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse17"
		density = 1
	gokuhouse18
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse18"
		density = 1
	gokuhouse19
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse19"
		density = 1
	gokuhouse20
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse20"
		density = 1
	gokuhouse21
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse21"
		density = 1
	gokuhouse22
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse22"
		density = 1
	gokuhouse23
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse23"
		density = 1
	gokuhouse24
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse24"
		density = 1
	gokuhouse25
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse25"
		density = 1
	gokuhouse26
		icon = 'gokuhouse.dmi'
		icon_state = "gokuhouse26"
		density = 1
	stairs
		icon = 'turfs.dmi'
		icon_state = "stairs"
	black
		icon = 'turfs.dmi'
		icon_state = "black"
		density = 1
	oblack
		icon = 'turfs.dmi'
		icon_state = "black"
		layer = MOB_LAYER + 999999
	dirt
		icon = 'turfs.dmi'
		icon_state = "dirt"
	snakeway
		icon = 'turfs.dmi'
		icon_state = "snakeway"
	snl
		icon = 'turfs.dmi'
		icon_state = "snl"
	snr
		icon = 'turfs.dmi'
		icon_state = "snr"
	snt
		icon = 'turfs.dmi'
		icon_state = "snt"
	snb
		icon = 'turfs.dmi'
		icon_state = "snb"
	cloud
		icon = 'turfs.dmi'
		icon_state = "cloud"
		density = 1
	gravleave
		Exit()
			usr.grav = 0
			return 1

	Void
		icon = 'turfs.dmi'
		icon_state = "black"
		density = 1
		opacity = 1
		layer = MOB_LAYER+1
	noflying
		Enter()
			if(usr.flight==1)
				return 1
			else
				return 0
	healexit
		Enter()
			usr.heal = 0
			return 1
	snow
		icon = 'turfs.dmi'
		icon_state = "snow"


	gravityenter
		icon = 'turfs.dmi'
		icon_state = "gravityenter"
		Enter()
			switch(input("Would you like to enter the Gravity Chamber?", "Gravity Chamber", text) in list ("Yes","No"))
				if("Yes")
					if(usr.zenni < 30000)
						usr << "<B>This costs 30000 zenni!"
					if(usr.zenni >= 30000)
						usr.icon_state = ""
						usr.density = 1
						usr.zenni -= 30000
						usr << "Okay! You may enter!"
						usr.loc=locate(33,111,11)
						sleep(3000)
						if(usr.dead == 0||usr.dead == null)
							usr.loc=locate(20,63,2)
							usr << "<b>Your time is up."
							usr.icon_state = ""
							usr.move = 1
						if(usr.dead == 1)
							..()
	gravityenter2
		icon = 'turfs.dmi'
		icon_state = "gravityenter"
		Enter()
			switch(input("Would you like to enter the Gravity Chamber?", "Gravity Chamber", text) in list ("Yes","No"))
				if("Yes")
					usr.icon_state = ""
					usr.density = 1
					if(usr.zenni < 30000)
						usr << "<B>This costs 30000 zenni!"
					if(usr.zenni >= 30000)
						usr.icon_state = ""
						usr.density = 1
						usr.zenni -= 30000
						usr << "Okay! You may enter!"
						usr.loc=locate(15,111,11)
						sleep(3000)
						if(usr.dead == 0||usr.dead == null)
							usr.loc=locate(21,63,2)
							usr << "<b>Your time is up."
							usr.icon_state = ""
							usr.move = 1
						if(usr.dead == 1)
							..()
	safe
		Enter()
			usr.safe = 1
			usr.npp = 1
			return  1
	nonsafe
		Enter()
			usr.safe = 0
			usr.npp = 1
			return  1


//Japanese//


	dragon
		icon = 'JapaneseWords.dmi'
		icon_state = "dragon"
		density = 0
	ball
		icon = 'JapaneseWords.dmi'
		icon_state = "ball"
		density = 0

	z
		icon = 'JapaneseWords.dmi'
		icon_state = "z"
		density = 0

obj/hairstrip
	icon = 'hair_black_spikey.dmi'
	icon_state = "hairstrip"
	layer = MOB_LAYER + 10

turf
	lookoutenter
		Entered()
			usr.grav=0
			usr.playergravity()
			usr.loc=locate(15,11,5)
	lookoutexit
		Entered()
			usr.grav=0
			usr.playergravity()
			usr.loc=locate(21,177,2)
	free
		Entered()
			usr.grav=0
			usr.safe = 0
			usr.npp = 0
			usr.playergravity()
			usr.loc=locate(128,121,2)
	DBDoor
		Entered()
			if(usr.guild=="Desert Bandits"||usr.guild=="Insane Operations")
				usr.loc=locate(88,38,12)
			else
				alert("This is not your guild house!")
	WhirlPool
		icon = 'Whirlpool.dmi'
		Entered()
			if(usr.guild=="Apocalyptic Realm")
				usr.loc=locate(188,189,4)
			else
				alert("This is not your guild house!")
	AFH
		icon = 'furniture.dmi'
		icon_state = "doorsouth"
		Entered()
			if(usr.guild=="AssasinZ from Hell")
				usr.loc=locate(2,45,4)
			else
				alert("This is not your guild house!")
	AFHsign
		icon = 'furniture.dmi'
		icon_state = "AFH"
		density = 1

	Hydrolic_Flames
		icon = 'furniture.dmi'
		icon_state = "doorsouth"
		Entered()
			if(usr.guild=="Hydrolic Flames")
				usr.loc=locate(63,29,4)
			else
				alert("This is not your guild house!")
turf
	htdoor
		Entered()
			usr.grav=0
			usr.playergravity()
			usr.loc=locate(75,150,11)
	htdoorexit
		Entered()
			usr.grav=0
			usr.loc=locate(14,22,5)
turf
	white
		icon='turfs.dmi'
		icon_state="white"
turf
	thougrav
		Enter()
			if(usr.maxpowerlevel >= 1000000)
				usr.random = rand(1,30)
				if(usr.random == 29)
					usr << "<b>You struggle a bit because of the gravity..."
					usr.maxpowerlevel += (rand(1,25))
				if(usr.random == 30)
					usr << "<b>You walk on this planet without a problem."

			if(usr.maxpowerlevel >= 100000 && usr.maxpowerlevel <= 1000000)
				usr.random = rand(1,12)
				if(usr.random == 1)
					usr << "<B>You walk through the gravity of this planet without a problem."
					usr.powerlevel -= (rand(1,300))
				if(usr.random == 2)
					usr << "<b>You feel a strained walking on this planet."
					usr.powerlevel -= (rand(1,900))
				if(usr.powerlevel > 0)
					usr.maxpowerlevel += (rand(0,20))
				else
					usr.KO()
					usr.loc=locate(139,4,12)
					usr << "<b>You are sent back to Kaios because this gravity is too much."

			if(usr.maxpowerlevel < 100000 && usr.maxpowerlevel >= 10001)
				usr.random = rand(1,12)
				if(usr.random == 1)
					usr << "<B>You walk through the gravity of this planet without a problem."
					usr.powerlevel -= (rand(1,500))
				if(usr.random == 2)
					usr << "<b>You feel strained walking on this planet."
					usr.powerlevel -= (rand(1,300))
				if(usr.powerlevel > 0)
					usr.maxpowerlevel += (rand(0,15))
				else
					usr.KO()
					usr.loc=locate(139,4,12)
					usr << "<b>You are sent back to Kaios because this gravity is too much."

			if(usr.maxpowerlevel < 10000)
				usr.random = rand(1,12)
				if(usr.random == 1)
					usr << "<B>You walk on the planet, feeling extremely strained.."
					usr.powerlevel -= (rand(1,10000))
				if(usr.random == 2)
					usr << "<b>You feel extremely strained walking on this planet."
					usr.powerlevel -= (rand(1,10000))
				if(usr.powerlevel > 0)
					usr.maxpowerlevel += (rand(0,10))
				else
					usr.KO()
					usr.loc=locate(42,8,1)
					usr << "<b>You are sent back to King Kais because this gravity is too much."

			return 1
turf
	tengrav
		Enter()
			if(usr.maxpowerlevel >=30000)
				usr.random = rand(1,50)
				if(usr.random==1)
					usr << "You walk through the gravity of this planet without a problem"
			if(usr.maxpowerlevel >= 10001)
				usr.random = rand(1,50)
				if(usr.random == 49)
					usr << "<b>You struggle a bit because of the gravity..."
					usr.maxpowerlevel += 1
				if(usr.random == 50)
					usr << "<b>You walk on this planet without a problem."

			if(usr.maxpowerlevel >= 1500 && usr.maxpowerlevel <= 10000)
				usr.random = rand(1,12)
				if(usr.random == 1)
					usr << "<B>You walk through the gravity of this planet without a problem."
				if(usr.random == 2)
					usr << "<b>You feel a little strained walking on this planet."
				usr.maxpowerlevel += 1
				usr.KO()
			if(usr.maxpowerlevel < 1500 && usr.maxpowerlevel >= 500)
				usr.random = rand(1,12)
				if(usr.random == 1)
					usr << "<B>You walk through the gravity of this planet without a problem."
				if(usr.random == 2)
					usr << "<b>You feel strained walking on this planet."
				usr.maxpowerlevel += (rand(0,2))
				usr.KO()
			if(usr.maxpowerlevel < 500)
				usr.random = rand(1,12)
				if(usr.random == 1)
					usr << "<B>You walk on the planet, feeling strained.."
				if(usr.random == 2)
					usr << "<b>You feel extremely strained walking on this planet."
				usr.maxpowerlevel += (rand(0,3))
				usr.KO()
			return 1
obj
	Doorway
		icon = 'afk.dmi'
		icon_state = ""
		density = 0
		Doorway
		Entered()
			if(usr.guild=="Desert Bandits")
				usr.loc=locate(23,1,1)
			else
				alert("This is not your guild house!")
turf
	jaildown
		icon = 'empty.dmi'
		icon_state = ""
		density = 0
		Entered()
			if(usr.gm==1)
				usr.loc=locate(39,91,6)
			else
				alert("You are not allowed in here!")
turf
	jailup
		icon = 'empty.dmi'
		icon_state = ""
		density = 0
		Entered()
			if(usr.gm==1)
				usr.loc=locate(17,48,6)
			else
				alert("You are not allowed in here!")
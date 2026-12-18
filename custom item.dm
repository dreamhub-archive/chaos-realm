atom/movable
	var
		saved = 0

mob
	var/list/inventory = list()

proc
	Icon2Item(mob/person, Type, itemicon as icon, itemname, attack as num)//verb that creates a variable asking the icon and the name for our item
		var/obj/I2I/IconItem/O = new//creates the item under a type of obj that lets you have clothing verbs.
		O.name = itemname//make the item's name what we defined
		O.icon = itemicon//make the item's icon what we defined
		O.loc = person.loc//make the item's loc where we're standing

mob/Admin
	verb
		Create_Item()
			set category = "Inventory"
			var/itemicon = input("What will be it's icon?") as icon
			var/itemname = input("What will be it's name?") as text
			Icon2Item(usr, "weapon", itemicon, itemname) //start the I2I proc and send it those variables.

obj
	I2I
		IconItem//an obj with no specifications apart from acting as a piece of clothing. It has no name/icon. We define these in Icon2Item.
			layer = MOB_LAYER +10
			verb
				Wear()
					set category = "Inventory"
					if(src.worn == 1)
						usr.overlays -= src.icon
						src.worn = 0
						usr << "You take off the [src.name]"
					else
						src.worn = 1
						usr.overlays += src.icon
						usr << "You put on the [src.name]"
				Get()
					set src in oview(2)
					usr.inventory += src
					src.Move(usr)
				Drop()
					set category = "Inventory"
					if(src.worn == 1)
						usr << "Not while its being worn."
					if(src.worn == 0)
						src.loc=locate(usr.x,usr.y+1,usr.z)
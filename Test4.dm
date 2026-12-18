obj
	TurnBased
		Fire_Extinguisher
			icon_state = "Ext"
			var
				Space

			Get()
				if(usr.isturn == 1)
					view() << "[usr] picks up a \red Fire Extinguisher"
					var/C = new/obj/TurnBased/Fire_Extinguisher/
					if(usr.NOitems != 5)
						usr.NOitems += 1
						if(usr.I1 == 0)
							C:Space = 1
							usr.Item1 = C
							usr.I1 = 1
						else
							if(usr.I2 == 0)
								C:Space = 2
								usr.Item2 = C
								usr.I2 = 1
							else
								if(usr.I3 == 0)
									C:Space = 3
									usr.Item3 = C
									usr.I3 = 1
								else
									if(usr.I4 == 0)
										C:Space = 4
										usr.Item4 = C
										usr.I4 = 1
									else
										if(usr.I5 == 0)
											C:Space = 5
											usr.Item5 = C
											usr.I5 = 1
						del(src)
					if(usr.NOitems == 5)
						usr << "You have no room for this!"
				else
					usr << "You cannot collect equipment now."
			DblClick()
				if(src.Space)
					if(usr.isturn == 1)
						view() << "\blue [usr] uses [src]!"
						for(var/turf/T in oview(1))
							if(T.name == "Fire")
								view() << "\blue [usr] puts out the fire!"
								T.icon_state = ""
						if(usr.onfire == 1)
							view() << "\blue [usr] puts himself out!"
							usr.Points += 2
							usr.onfire = 0
							if(usr.GUN == "FF")
								usr.icon_state = "FF"
							if(usr.GUN == "R")
								usr.icon_state = "R"
							if(usr.GUN == "GL")
								usr.icon_state = "GL"
							if(usr.GUN == "CS")
								usr.icon_state = "CS"
							if(usr.GUN == "")
								usr.icon_state = "alive"
						usr.NOitems -= 1
						if(src.Space == 1)
							usr.I1 = 0
						if(src.Space == 2)
							usr.I2 = 0
						if(src.Space == 3)
							usr.I3 = 0
						if(src.Space == 4)
							usr.I4 = 0
						if(src.Space == 5)
							usr.I5 = 0
						del(src)
					else
						usr << "You cannot use this yet!"
var
	global
		E1
		E2
		E3
obj
	Locked
		var
			Code = 0
			Reward
			Num
			CN
		icon = 'misc.dmi'
		verb
			Open()
				set src in oview(1)
				set category = "Actions"
				var/check = input("What Combination do you enter?","Opening [src]") as num
				if(check == src.Code)
					usr << "Correct!"
					if(src.Reward == 1)
						usr << "You find [Num] bullets!"
						usr.ammo += Num
					if(src.Reward == 2)
						usr << "You find [Num] medipacks!"
						usr.Life += Num*2
					if(src.Reward == 3)
						view() << "\red The Door Slides Open"
						src.density = 0
						src.opacity = 0
						src.icon_state = "codopen"
						src.name = "Floor"
					src.Code = ""
				else
					usr << "..nothing happens.."
		Locker
			icon_state = "locker"
			Reward = 1
			Num = 10
			CN = 1
		Locked_Door
			icon_state = "codoor"
			CN = 2
			density = 1
			opacity = 1
			Reward = 3
		Lab_Door
			icon_state = "codoor"
			density = 1
			opacity = 1
			Reward = 3
			CN = 3
		Card_Door
			icon_state = "codoor"
			density = 1
			opacity = 1
			Open()
				if(usr.KEY1 == 1)
					usr << "\blue You swipe the keycard..."
					usr << "\blue ...and the door opens!"
					src.density = 0
					src.opacity = 0
					src.icon_state = "codopen"
					src.name = "Floor"
				else
					usr << "<B><font size=1>You need the <font color=blue>Blue</font> keycard!"
		Odd_Wall
			icon = 'turfs.dmi'
			icon_state = "wall"
			density = 1
			opacity = 1
			Open()
				if(src.density == 1)
					usr << "\blue You place your hand in the hand scanner..."
					usr << "\blue ...and the door opens!"
					src.density = 0
					src.opacity = 0
					src.icon_state = "floor"
					src.name = "Floor"
				else
					usr << "\blue You knock on the floor twice..."
					usr << "\blue and the door closes!"
					src.density = 1
					src.opacity = 1
					src.icon_state = "wall"
					src.name = "Special Door"
		Aleins_House
			icon_state = "codoor"
			density = 1
			opacity = 1
			name = "Alein's House"
			var/list/Access = list("Alein")
			Open()
				if(usr.key in Access)
					usr << "<font size=1 color=blue>You place your hand in the hand scanner...</font>"
					usr << "<font size=1 color=blue>...and the door opens!</font>"
					src.density = 0
					src.opacity = 0
					src.icon_state = "codopen"
					src.name = "Floor"
					sleep(20)
					src.density = 1
					src.opacity = 1
					src.icon_state = "codoor"
					src.name = "Special Door"
				else
					usr << "<B><font size=1>You aren't allowed in!</font></b>"
mob
	var
		KEY1 = 0
obj
	Keys
		BCK
			name = "Blue Key Card"
			icon = 'misc.dmi'
			icon_state = "Card Key"
			verb
				Get()
					set category = "Actions"
					set src in oview(0)
					if(usr.isturn == 1)
						view() << "[usr] picks up a \blue Blue key card."
						usr.KEY1 = 1
						del(src)
					else
						usr << "You cannot collect this yet!"
world
	New()
		..()
		for(var/obj/Locked/L in world)
			if(L.Code == 0)
				L.Code = rand(1,989)
				if(L.CN == 1)
					E1 = L.Code
				if(L.CN == 2)
					E2 = L.Code
				if(L.CN == 3)
					E3 = L.Code
area
	Oozehide
		name = "Floor"
		Entered(var/mob/M)
			if(istype(M,/mob/PC))
				var/mob/G
				if(src.TYP == 1)
					G = new/mob/Oozes/Blue_Ooze(usr.loc)
				if(src.TYP == 2)
					G = new/mob/Oozes/Red_Ooze(usr.loc)
				view(M) << "<font size=1 color=red>[G] Springs from the floor and englulfs [M]!</font>"
				M.Life -= 1
				M << "<B><font size=1 color=red>[G] tightens its grip around your neck!</B></font>"
				if(M.Life <= 0)
					view(M) << "<B><font size=1 color=red>[M] is overcome by the [G]!</b></font>"
					M.Tcheck()
				sleep(18)
				step_rand(G)
				G.icon_state = "hiding"
				sleep(7)
				step_rand(G)
				sleep(9)
				step_rand(G)
				sleep(11)
				step_rand(G)
				del(src)
		var
			TYP
		Bhide
			TYP = 1
		Rhide
			TYP = 2
mob
	var
		ORIG
		DEATH
	proc
		OBSORB(var/mob/PC/M)
			view(M) << "<font size=1 color=red>[src] springs from the floor and englulfs [M]!</font>"
			M.Life -= 1
			M << "<B><font size=1 color=red>[src] tightens its grip around your neck!</B></font>"
			src.icon_state = ORIG
			sleep(18)
			if(M.Life <= 0)
				view(M) << "<B><font size=1>[M] is overcome by the [src]!</b></font>"
				M.Tcheck()
			src.Life -= 1
			if(src.Life == 0)
				view(M) << "<font size=1><B>The [src] expires..</B></font>"
				var/obj/G = new(src.loc)
				G.name = "Dead [src]"
				G.icon = 'Ooze.dmi'
				G.icon_state = src.DEATH
				del(src)
			else
				step_rand(src)
				src.icon_state = "hiding"
				sleep(7)
				step_rand(src)
				sleep(9)
				step_rand(src)
				sleep(11)
				step_rand(src)
	Oozes
		icon = 'Ooze.dmi'
		density = 1
		Blue_Ooze
			Life = 1
			icon_state = "O1"
			ORIG = "O1"
			DEATH = "O1D"
		Red_Ooze
			Life = 3
			icon_state = "O2"
			ORIG = "O2"
			DEATH = "O2D"
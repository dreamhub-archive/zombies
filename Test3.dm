mob
	var
		over = 0
		TYP = "shoots"
		ammoused = 1
mob
	var
		Points = 0
	PC
		Bump(mob/M)
			if (istype(M,/mob/Zombies))
				if(M.over == 0)
					var/T = rand(1,8)
					if(T >= usr.Combat)
						usr << "<B><font size=1>You push the [M] over!</font></B>"
						if(M.onfire != 1)
							if(usr.onfire == 1)
								view() << "<font size=1 color=red>[usr] sets [M] on fire!</font>"
								M.onfire = 1
								M.icon_state = "Fover"
							else
								M.icon_state = "over"
						else
							M.icon_state = "Fover"
						M.over = 1
					else
						usr << "<B><font size=1>You attack the [M] but it just keeps coming!</B></font>"
					return
				if(M.over == 1)
					usr << "You kick the [M] in anger..."
					var/Q = rand(3,usr.Str+2)
					if(Q >= usr.Str)
						new/obj/Zombie_Corpse (M.loc)
						new/obj/gore (M.loc)
						M.icon_state = ""
						view() << "\red [usr] crushes the [M]'s head!"
						usr.Points += 10
						del(M)
					else
						usr << "...nothing happens..."
			if (istype(M,/mob/))
				if(M.NPC == 0)
					if(src.onfire == 1)
						var/F = rand(1,5)
						if(F == 5)
							view() << "<B><font size=1 color=red>[src] sets [M] on fire!</b></font>"
							M.icon_state = "on fire"
							M.onfire = 1
			if(istype(M,/mob/Oozes))
				usr.loc = M.loc
				M.OBSORB(usr)
mob
	proc
		Endgame()
			var
				HiScore = 0
				Winner = ""
			world << ""
			world << "<B><font size=1>The Game Has ended! [src] made it out alive!</B></font>"
			src.Points += 150
			for(var/mob/M in world)
				if(M.client)
					if(M.Points >> HiScore)
						HiScore = M.Points
						Winner = "[M]"
			world << "<B><font size=1>And the winner is....</B></font>"
			world << "<B><font size=1>[Winner], with the score of..</B></font>"
			world << "<B><font size=1><U>[HiScore]!</B></U></font>"
			world << ""
			world.Reboot()

mob
	var
		Guns = 1
		GUN = ""
obj
	weapons
		var
			equipped = 0
		Uzi
			icon = 'misc.dmi'
			icon_state = "uzi"
			verb
				Get()
					set category = "Actions"
					set src in oview(0)
					if(usr.isturn == 1)
						if(usr.Guns != 2)
							usr.Guns += 1
							view() << "[usr] grabs a \blue [src]"
							src.Move(usr)
						else
							usr << "You need to drop a weapon!"
					else
						usr << "You cannot collect equipment now."
				Drop()
					set category = "Actions"
					if(usr.isturn == 1)
						if(src.equipped == 0)
							usr.Guns -= 1
							src.Move(usr.loc)
						else
							usr << "Un-equipp [src] first!"
					else
						usr << "You cannot drop weapons yet."
				Use()
					set category = "Actions"
					if(usr.isturn == 1)
						var/Whitch = input("Which weapon would you like to equip?") in list("Pistol","Uzi")
						if(Whitch == "Pistol")
							usr.ammo = round(usr.ammo)
							usr.G = 0
							usr.Acc = 3
							usr.GUN = ""
							usr.ammoused = 1
							if(usr.onfire == 0)
								usr.icon_state = "alive"
							view() << "[usr] pulls out a \red Pistol"
							src.equipped = 0
						if(Whitch == "Uzi")
							view() << "[usr] pulls out a \red Uzi"
							if(usr.onfire == 0)
								usr.icon_state = "UZI"
							usr.G = "UZI"
							usr.Acc = 3
							usr.Range =  2
							usr.ammoused = 0.5
		Flamethrower
			icon = 'misc.dmi'
			icon_state = "FF"
			verb
				Get()
					set category = "Actions"
					set src in oview(0)
					if(usr.isturn == 1)
						if(usr.Guns != 2)
							usr.Guns += 1
							view() << "[usr] grabs a \blue [src]"
							src.Move(usr)
						else
							usr << "You need to drop a weapon!"
					else
						usr << "You cannot collect equipment now."
				Drop()
					set category = "Actions"
					if(usr.isturn == 1)
						if(src.equipped == 0)
							usr.Guns -= 1
							src.Move(usr.loc)
						else
							usr << "Un-equipp [src] first!"
					else
						usr << "You cannot drop weapons yet."
				Use()
					set category = "Actions"
					if(usr.isturn == 1)
						var/Whitch = input("Which weapon would you like to equip?") in list("Pistol","Flamethrower")
						if(Whitch == "Pistol")
							usr.G = 0
							usr.GUN = ""
							if(usr.onfire == 0)
								usr.icon_state = "alive"
							view() << "[usr] pulls out a \red Pistol"
							src.equipped = 0
						else
							if(src.equipped == 0)
								usr.G = 2
								usr.GUN = "FF"
								view() << "[usr] puts on a \red Flamethrower"
								if(usr.onfire == 0)
									usr.icon_state = "FF"
								src.equipped =1
							else
								usr << "Your already using that"
					else
						usr << "You cannot change your weapon yet."
		Rifle
			icon = 'misc.dmi'
			icon_state = "rifle"
			verb
				Get()
					set category = "Actions"
					set src in oview(0)
					if(usr.isturn == 1)
						if(usr.Guns != 2)
							usr.Guns += 1
							view() << "[usr] grabs a \blue [src]"
							src.Move(usr)
						else
							usr << "You need to drop a weapon!"
					else
						usr << "You cannot collect equipment now."
				Drop()
					set category = "Actions"
					if(usr.isturn == 1)
						if(src.equipped == 0)
							usr.Guns -= 1
							src.Move(usr.loc)
						else
							usr << "Un-equip [src] first!"
					else
						usr << "You cannot drop weapons yet."
				Use()
					set category = "Actions"
					if(usr.isturn == 1)
						var/Whitch = input("Which weapon would you like to equip?") in list("Pistol","Rifle")
						if(Whitch == "Pistol")
							usr.G = 0
							usr.GUN = ""
							if(usr.onfire == 0)
								usr.icon_state = "alive"
							view() << "[usr] pulls out a \red Pistol"
							usr.Range = 3
							src.equipped = 0
						else
							if(src.equipped == 0)
								usr.Range = 4
								usr.GUN = "R"
								view() << "[usr] pulls out a \red Rifle"
								if(usr.onfire == 0)
									usr.icon_state = "R"
								src.equipped =1
							else
								usr << "Your already using that"
					else
						usr << "You cannot change your weapon yet."

		Grenade_Launcher
			icon = 'misc.dmi'
			icon_state = "GL"
			verb
				Get()
					set category = "Actions"
					set src in oview(0)
					if(usr.isturn == 1)
						if(usr.Guns != 2)
							usr.Guns += 1
							view() << "[usr] grabs an \blue [src]"
							src.Move(usr)
						else
							usr << "You need to drop a weapon!"
					else
						usr << "You cannot collect equipment now."
				Drop()
					set category = "Actions"
					if(usr.isturn == 1)
						if(src.equipped == 0)
							usr.Guns -= 1
							src.Move(usr.loc)
						else
							usr << "Un-equipp [src] first!"
					else
						usr << "You cannot drop weapons yet."
				Use()
					set category = "Actions"
					if(usr.isturn == 1)
						var/Whitch = input("Which weapon would you like to equip?") in list("Pistol","Grenade Launcher")
						if(Whitch == "Pistol")
							usr.G = 0
							usr.GUN = ""
							if(usr.onfire == 0)
								usr.icon_state = "alive"
							view() << "[usr] pulls out a \red Pistol"
							src.equipped = 0
						else
							if(src.equipped == 0)
								usr.G = 2
								usr.GUN = "GL"
								view() << "[usr] pulls out an \red Grenade Launcher"
								if(usr.onfire == 0)
									usr.icon_state = "GL"
								src.equipped = 1
							else
								usr << "Your already using that"
					else
						usr << "You cannot change your weapon yet."

		Chainsaw
			icon = 'misc.dmi'
			icon_state = "CS"
			verb
				Get()
					set category = "Actions"
					set src in oview(0)
					if(usr.isturn == 1)
						if(usr.Guns != 2)
							usr.Guns += 1
							view() << "[usr] grabs an \blue [src]"
							src.Move(usr)
						else
							usr << "You need to drop a weapon!"
					else
						usr << "You cannot collect equipment now."
				Drop()
					set category = "Actions"
					if(usr.isturn == 1)
						if(src.equipped == 0)
							usr.Guns -= 1
							src.Move(usr.loc)
						else
							usr << "Un-equipp [src] first!"
					else
						usr << "You cannot drop weapons yet."
				Use()
					set category = "Actions"
					if(usr.isturn == 1)
						var/Whitch = input("Which weapon would you like to equip?") in list("Pistol","Chainsaw")
						if(Whitch == "Pistol")
							usr.G = 0
							usr.GUN = ""
							usr.TYP = "shoots"
							usr.Range = 3
							usr.Acc = 3
							if(usr.onfire == 0)
								usr.icon_state = "alive"
							view() << "[usr] pulls out a \red Pistol"
							src.equipped = 0
						else
							if(src.equipped == 0)
								usr.GUN = "CS"
								view() << "[usr] pulls out a \red Chainsaw"
								if(usr.onfire == 0)
									usr.icon_state = "CS"
								src.equipped = 1
								usr.Acc = 4
								usr.TYP = "saws"
								usr.Range = 1
							else
								usr << "Your already using that"
					else
						usr << "You cannot change your weapon yet."
	flame
		name = "Fire"
		icon = 'misc.dmi'
		icon_state = "flame"
	ash
		name = "Ash"
		icon = 'misc.dmi'
		icon_state = "ash"
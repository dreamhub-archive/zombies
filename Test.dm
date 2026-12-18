var
	global
		list
			playerlist = new()
			roster = new()
		focus
	var
		AFK = 0
mob
	PC
		Click()
			usr << "This is [src]!"
			if(src.Life <= 2)
				usr << "He looks severely hurt"
			else if(src.Life > 2 && src.Life < 4)
				usr << "He looks badly hurt."
			else if(src.Life > 3 && src.Life < 5)
				usr << "He looks scathed."
			else if(src.Life > 4)
				usr << "He looks fine."
		Alive = 1
		Login()
			..()
			if(!src.client.address)
				Host = src
				world.status = "Version [world.version] hosted by [Host]"
			src.immobile = 1
			src.icon_state = "blanc"
			src.loc = locate(91,85,1)
			src.verbs -= /mob/verb/Join_Game
			NOplayers += 1
			if(NOplayers == 1)
				usr.verbs += /mob/Admin/verb/Start_Game

client
	Del()
		NOplayers -= 1
		playerlist.Remove("---- <B>[usr]</B>  <U>||</U>  <i>[usr.key]</i>")
		if(usr.ingame == 1)
			if(GameStart == 0)
				NOplayersIG -= 1
				MNOplayersIG -= 1
				IGplayers.Remove("\icon[usr]-<B>[usr]</B>-([usr.key])")
				IGplayers.Remove("<B>It is currently.</B> [usr]'s Turn.")
			if(GameStart == 1)
				NOplayersIG -= 1
				MNOplayersIG -= 1
				IGplayers.Remove("\icon[usr]-<B>[usr]</B>-([usr.key])")
				IGplayers.Remove("<B>It is currently.</B> [usr]'s Turn.")
				world << "<B> \red [usr] has wussed out! </B>"
		. = ..()

obj
	Zombie_Corpse
		icon = 'Zombies.dmi'
		icon_state = "dead"
		layer = OBJ_LAYER+1
	Player_Corpse
		icon = 'players.dmi'
		icon_state = "dead"
		layer = OBJ_LAYER+1
	Parts
		icon = 'misc.dmi'
		icon_state = "parts"
	TurnBased
		verb
			Get()
				set category = "Action"
				set src in oview(0)
				if(usr.isturn == 1)
					if(src.name == "Bullets")
						view() << "[usr] picks up some \red Bullets."
						usr.ammo += 2
					if(src.name == "Medikit")
						usr.Life += 1
						view() << "[usr] picks up a \red Medikit."
					if(src.name == "Large Medikit")
						usr.Life += 5
						view() << "[usr] picks up a \red Medikit."
					if(src.name == "Bullet Pack")
						usr.ammo += 15
						view() << "[usr] picks up some \red Bullets."
					del(src)
				else
					usr << "You cannot collect equipment now."
		icon = 'misc.dmi'
		Bullets
			icon_state = "bullets"
		Bullet_Pack
			icon_state = "bullets"
		Medikit
			icon_state = "medikit"
		Large_Medikit
			icon_state = "medikit"
var
	global
		NOplayers = 0
		NOplayersIG = 0
		MNOplayersIG = 0
		GameStart = 0
		list
			IGplayers[10]
mob
	var
		onfire = 0
	Zombies
		Click()
			sleep(5)
			if(usr.isturn == 1)
				if(usr.GUN == "CS")
					var/K = rand(1,10)
					if(K == 1)
						usr.Guns -= 1
						usr << "<B><font size=1>The Chainsaw's saw breaks!<font size=1></B>"
						usr.G = 0
						usr.GUN = ""
						usr.TYP = "shoots"
						usr.Range = 3
						usr.Acc = 3
						if(usr.onfire == 0)
							usr.icon_state = "alive"
						view() << "[usr] pulls out a \red Pistol"
						for(var/obj/M in usr.contents)
							del(M)
				if(usr.G in list(0,"UZI"))
					if(src in oview(usr.Range))
						if(usr.ammo != 0)
							if(usr.GUN != "CS")
								usr.ammo -= usr.ammoused
							var/HIT = rand(1,usr.Acc+2)
							if(HIT >= usr.Acc)
								usr.AP -= 1
								view() << "\red [usr] [usr.TYP] [src]!"
								if(usr.GUN == "CS")
									new/obj/gore (src.loc)
								if (istype(src,/mob/Zombies))
									var/obj/Zombie_Corpse/U = new(src.loc)
									if(src.onfire == 1)
										U.icon_state = "Fover"
									src.icon_state = ""
									usr.Points += 10
									usr.Cleanup()
									del(src)
							else
								usr.AP -= 1
								view() << "\red [usr] misses [src]!"
								usr.Cleanup()
						else
							if(usr.GUN == "CS")
								var/HIT = rand(2,usr.Acc+2)
								if(HIT >= usr.Acc)
									usr.AP -= 1
									view() << "\red [usr] [usr.TYP] [src]!"
									if(usr.GUN == "CS")
										new/obj/gore (src.loc)
									if (istype(src,/mob/Zombies))
										var/obj/Zombie_Corpse/U = new(src.loc)
										if(src.onfire == 1)
											U.icon_state = "Fover"
										src.icon_state = ""
										usr.Points += 10
										usr.Cleanup()
										del(src)
							else
								usr << "Your out of ammo!"
					else
						usr << "Target out of range!"
				if(usr.G == 1)
					if(src in oview(4))
						var/Y = new/mob/boom (src.loc)
						sleep(5)
						del(Y)
						if(src.name == "Zombie")
							view() << "\red Gore splatters everywhere!"
							new/obj/Zombie_Corpse (src.loc)
							new/obj/gore (src.loc)
							src.icon_state = ""
							usr.Points += 10
						for(var/mob/Z in oview(1,src))
							var/mob/boom/N = new(Z.loc)
							sleep(5)
							del(N)
							if(istype(Z,/mob/Zombies))
								view() << "\red Gore splatters everywhere!"
								new/obj/Zombie_Corpse (Z.loc)
								new/obj/gore (Z.loc)
								Z.icon_state = ""
								usr.Points += 5
								del(Z)
							else
								if(Z.NPC == 0)
									if(Z.Life > 0)
										view() << "\red [Z] is hit!"
										Z.Life -= 2
										Z.Tcheck()
										usr.Points -= 5
										new/obj/splatter (Z.loc)
						usr.G = 0
						usr.AP -= 1
						usr.Cleanup()
						del(src)
					else
						usr.G = 0
						usr << "Target was out of range... The grenade does nothing..."
						usr.AP -= 1
						usr.Cleanup()
				if(usr.GUN == "FF")
					var
						burn = 4
					if(usr.isturn == 1)
						view() << "\red [usr] fires his Flamethrower!"
						var/obj/flame/M = new(usr.loc)
						while(burn != 0)
							sleep(2)
							step_towards(M,src)
							burn -= 1
							for(var/mob/U in oview(0,M))
								if(istype(U,/mob/Zombies))
									usr.Points += 2
									U.icon_state = "on fire"
									U.onfire = 1
								if(istype(U,/mob/PC))
									usr.Points -= 2
									usr << "<B><font size=1 color=red>You set fire to [U]!</font></B>"
									U.icon_state = "on fire"
									U.onfire = 1
								if(istype(U,/mob/Oozes))
									view() << "\red The hidden [U] was set on fire!"
									var/obj/KK = new(U.loc)
									KK.name = "Ooze Remains"
									KK.icon = 'Ooze.dmi'
									KK.icon_state = "FR"
									del(U)
							for(var/turf/W in oview(0,M))
								if(W.density == 1)
									spawn(4)
									del(M)
									return
						if(burn == 0)
							del(M)
						usr.AP -= 1
						usr.Cleanup()
				if(usr.GUN == "GL")
					view() << "\red [usr] fires his Grenade Launcher!"
					if(usr.ammo >= 2)
						usr.ammo -= 2
						if(src in oview(4))
							var/Y = new/mob/boom (src.loc)
							sleep(5)
							del(Y)
							if(src.name == "Zombie")
								view() << "\red Gore splatters everywhere!"
								new/obj/Zombie_Corpse (src.loc)
								new/obj/gore (src.loc)
								src.icon_state = ""
								usr.Points += 2
							for(var/mob/Z in oview(1,src))
								var/N = new/mob/boom (Z.loc)
								sleep(5)
								del(N)
								if(Z.name == "Zombie")
									view() << "\red Gore splatters everywhere!"
									new/obj/Zombie_Corpse (Z.loc)
									new/obj/gore (Z.loc)
									Z.icon_state = ""
									usr.Points += 2
									del(Z)
								else
									if(Z.NPC == 0)
										view() << "\red [usr] is hit!"
										Z.Life -= 2
										Z.Tcheck()
										usr.Points -= 5
										new/obj/splatter (Z.loc)
							usr.AP -= 1
							usr.Cleanup()
							del(src)
						else
							usr << "Target was out of range... The grenade does nothing..."
							usr.AP -= 1
							usr.Cleanup()
					else
						usr << "Not enough ammo to use grenade launcher!"
						return


		Bump(mob/M)
			if (istype(M,/mob/PC))
				if(M.Life >> 0)
					M << "<font size=1 color=red><B>The [src] takes a bite out of you!</B></font>"
					M.Life -= 1
					if(src.name == "Specter")
						view() << "\red The Specter reveals itself!"
						src.icon_state = "Z[rand(1,3)]"
					new/obj/splatter (M.loc)
					if(src.onfire == 1)
						var/X = rand(1,5)
						if(X == 3)
							view() << "<B><font size=1 color=red>[M] is on fire!</B></font>"
							M.icon_state = "on fire"
							M.onfire = 1
					M.Tcheck()
			else
				return
mob
	proc
		Tcheck()
			if(src.Life <= 0)
				src.icon_state = "alive"
				src.playerno = 0
				src.Life = 0
				src.AP = 0
				src.ingame = 0
				world << "<B><font size=1 color=red>[src] is dead...</B></font>"
				if(src.KEY1 == 1)
					new/obj/Keys/BCK(src.loc)
				MNOplayersIG -= 1
				NOplayersIG -= 1
				src.Playing = 0
				IGplayers.Remove("\icon[src]-<B>[src]</B>-([src.key])")
				if(usr.onfire == 0)
					var/obj/Player_Corpse/D = new(src.loc)
					if(src.key in Police)
						D.icon = 'police.dmi'
					D.name = "[src]'s Corpse"
				if(usr.onfire == 1)
					var/obj/ash/D = new(usr.loc)
					D.name = "[src]'s Ashes"
				src.loc = locate(12,19,1)
				src.immobile = 0
				src.ingame = 0
				src.Alive = 0
				src.onfire = 0
				src.Points = 0
				src.verbs -= /mob/Game/verb/End_Turn
				for(var/obj/Q in src.T)
					del(Q)
			else
				return
	var
		playerno = 0
		isturn = 0
		ammo = 7
	verb
		Join_Game()
			set category = "Actions"
			if(usr.Playing == 0)
				if(NOplayersIG != 10)
					roster.Add(usr)
					world << "<FONT SIZE=1 COLOR=blue><B>[src]</b> has applied to play.</font>"
					usr << "<font size=1>You have applied to play.. please wait for the Host to start the game.</font>"
					usr.loc = locate(21,17,1)
					usr.verbs -= /mob/verb/Join_Game
					NOplayersIG += 1
					MNOplayersIG += 1
					IGplayers.Add("\icon[usr]-<B>[src]</B>-([src.key])")
					usr.ingame = 1
				else
					usr << "<font size=1><b>The game is full!</b> Please wait for a new game!</font>"
	Game
		verb
			Left()
				set category = "Turn Actionss."
				set desc = "Move West, it costs 1AP"
				usr.AP -= 1
				usr.immobile = 0
				usr.client.West()
				usr.immobile = 1
				usr.Cleanup()
			Right()
				set category = "Turn Actionss."
				set desc = "Move East, it costs 1AP"
				usr.AP -= 1
				usr.immobile = 0
				usr.client.East()
				usr.immobile = 1
				usr.Cleanup()
			Up()
				set category = "Turn Actionss."
				set desc = "Move North, it costs 1AP"
				usr.AP -= 1
				usr.immobile = 0
				usr.client.North()
				usr.immobile = 1
				usr.Cleanup()
			Down()
				set category = "Turn Actionss."
				set desc = "Move South, it costs 1AP"
				usr.AP -= 1
				usr.immobile = 0
				usr.client.South()
				usr.immobile = 1
				usr.Cleanup()
			Up_Left()
				set category = "Turn Actionss."
				set desc = "Move Northwest, it costs 1AP"
				usr.AP -= 1
				usr.immobile = 0
				usr.client.Northwest()
				usr.immobile = 1
				usr.Cleanup()
			Up_Right()
				set category = "Turn Actionss."
				set desc = "Move Northeast, it costs 1AP"
				usr.AP -= 1
				usr.immobile = 0
				usr.client.Northeast()
				usr.immobile = 1
				usr.Cleanup()
			Down_Left()
				set category = "Turn Actionss."
				set desc = "Move Southwest, it costs 1AP"
				usr.AP -= 1
				usr.immobile = 0
				usr.client.Southwest()
				usr.immobile = 1
				usr.Cleanup()
			Down_Right()
				set category = "Turn Actionss."
				set desc = "Move Southeast, it costs 1AP"
				usr.AP -= 1
				usr.immobile = 0
				usr.client.Southeast()
				usr.immobile = 1
				usr.Cleanup()
			End_Turn()
				set category = "Commands"
				set desc = "End your turn Early."
				usr.AP = 0
				usr.Cleanup()
mob
	boom
		name = ""
		icon = 'misc.dmi'
		icon_state = "boom"
mob
	Admin
		verb
			Start_Game()
				set category = "Actions"
				GameMode()
				if(NOplayersIG != 0)
					for(var/mob/PC/PL in roster)
						PL << "<B><font size=1 color=red>The Horror Begins....</B></font>"
						PL.immobile = 1
						PL.Playing = 1
						if(PL.key == "Alein")
							PL.loc = locate(62,45,1)
						else
							PL.loc = locate(41,44,1)
					for(var/mob/PC/P in world)
						P.verbs -= /mob/verb/Join_Game
						P.verbs -= /mob/Admin/verb/Start_Game
					GameStart = 1
					world << "<font size=1 color=blue><B>The Game has begun!</B></font>"
					TakeTurnProc()
					world.turns()
				else
					usr << "<B><font size=1>There are no players in the lobby, wait for players to join.</font></B>"
			Teleport()
				set category = "Actions"
				switch(input("Who do you want to teleport to?","Teleportation")in list("Helipad Codes","Lab Exit","Blue Keycard","Cancel"))
					if("Helipad Codes")
						usr.loc=locate(15,42,1)
					if("Lab Exit")
						usr.loc=locate(60,17,1)
					if("Blue Keycard")
						usr.loc=locate(48,73,1)
			Boot()
				set category = "Actions"
				var/list/List = new()
				for(var/mob/M in world)
					if(M.client)
						List += M
				List += "Cancel"
				var/mob/Input = input("Who do you want to boot, if anyone at all?","Boot")in List
				if(Input == "Cancel")
					..()
				else if(src.key == Input.key)
					src << "You are not allowed to boot yourself."
				else if(Input.PoliceLevel > src.PoliceLevel)
					src << "You cannot boot a moderator in a higher rank than you!"
				else if(Input.PoliceLevel == src.PoliceLevel)
					src << "You cannot boot a moderation in the same rank as you are!"
				else
					switch(alert("Are you absolutely positive you want to boot [Input]?","Are you sure?","Yes","No"))
						if("Yes")
							world << "[Input] has been booted by [src]!"
							del(Input)
			Training_Course()
				set category = "Actions"
				var/list/List = new()
				for(var/mob/M in world)
					if(M.client)
						List += M
				var/mob/Input = input("Who do you want to boot, if anyone at all?","Boot")in List|null
				if(!Input) return
				Input.loc = locate(48,65,3)
mob
	var
		PoliceLevel = 0
	Logout()
		world << "<b><font size=1>[src] left!</b></font>"
		if(src.Playing == 1)
			src.Life = 0
			src.Tcheck()
			del(src)
		else
			del(src)
mob
	var
		AP = 0
proc
	TakeTurnProc()
		world << "<font color=blue size=1><b>The Survivors Scurry...</b></font>"
		for(var/mob/us)
			if(us.Playing == 1)
				if(us.AFK == 0)
					if(us.AP > 0) return
					if(us.key == "Thief jack")
						us.AP = rand(7,8)
					else
						us.AP = rand(2,6)
					us << "<B><font size=1>You have [us.AP] AP for this turn!</B></font>"
					us.isturn = 1
					us.verbs += /mob/Game/verb/End_Turn
var/list/COW = list("Thief jack","ZeroCrash","Ninja Brad","Link43130")
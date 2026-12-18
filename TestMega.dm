var/list/Creators = list("Thorg","Thief jack")
var/list/GameModes = list("Classic")
proc
	GameMode()
		var/P = pick(GameModes)
		world << "<b>Game Mode:</b>"
		world << "<b>[P]:</b> <font size=1><b>One player must survive and leave the city or else the zombies will slowly take over!</b></font>"
turf
	Start
		icon = 'zombies!.bmp'
	Join
		icon = 'join.bmp'
		Click()
			usr << sound('marchofthedead.mid',1)
			usr.client.eye = usr
			usr.client.perspective = usr
			usr.icon_state = "alive"
			usr.loc = locate(12,19,1)
			usr.immobile = 0
			world << "<font size=1 color=blue><B>[usr] has wandered into his meeting with death...</B></font>"
			usr << "<font size=1><B>Welcome to the lounge.</B>"
			if(GameStart == 0)
				usr.verbs += /mob/verb/Join_Game
			if(Voting == 1)
				usr.verbs -= /mob/verb/Vote_to_Start
			if(usr.key == "Uub")
				usr.name = "Hentai Baka"
			if(usr.key in COW)
				usr.name = "[usr.key]"
			if(usr.key == "Thorg")
				usr.icon = 'thorg.dmi'
			if(usr.key in Police)
				usr.verbs += typesof(/mob/Admin/verb/)
				usr.icon = 'police.dmi'
				usr.Class = "Policeman"
				usr.PoliceLevel = 1
				usr.Range = 7
			if(usr.key == "Ninja Brad")
				usr.icon = 'brad.dmi'
			if(usr.key != "Thief jack")
				usr.verbs -= /mob/Admin/verb/Teleport
			if(usr.key in Creators)
				usr.PoliceLevel = 2
			usr.ingame = 0
var
	global
		NOturnsdone = 0
world
	New()
		..()

	proc
		turns()
			var
				total = 0
			sleep(110)
			sleep(110)
			for(var/mob/M in world)
				if(M.ingame == 1)
					total += 1
			if(total == 0)
				world << "<B><font color=red size=1>The survivors have failed...</B></font>"
				world.Reboot()
			else
				if(NOturnsdone == MNOplayersIG)
					world << "<font color=red size=1><b>The Dead Walk!</font></b>"
					for(var/mob/Zombies/Z in world)
						Z.Walk()
					NOturnsdone = 0
					sleep(10)
					TakeTurnProc()
				else
					MNOplayersIG = 0
					NOturnsdone = 0
					for(var/mob/M in world)
						if(M.ingame == 1)
							MNOplayersIG += 1
							NOturnsdone += 1
							if(M.AP != 0)
								M.AP = 0
								M << "<B><font color=blue size=1>Out of Time!</font></B>"
								M.Cleanup()
					NOturnsdone = MNOplayersIG
					if(NOturnsdone == MNOplayersIG)
						world << "<B><font color=blue size=1>The Dead Walk!</B></font>"
						for(var/mob/Zombies/Z in world)
							Z.Walk()
						for(var/mob/Phantomb/P in world)
							step_rand(P)
							step_rand(P)
						NOturnsdone = 0
						sleep(10)
						TakeTurnProc()
			world.turns()






area
	MASTER
		density = 1
	Randporters
		var
			TYP
			TO
			LINKED = 0
			LOCTO
		Rand1
			TYP = 1
			TO = 2
			Entered(var/mob/M)
				if(M.NPC != 0)
					if(src.LINKED == 0)
						var/where = rand(1,2)
						if(where == 1)
							src.LOCTO = locate(9,100,1)
						if(where == 2)
							src.LOCTO = locate(25,100,1)
						for(var/area/Randporters/A in world)
							if(A.TYP == src.TO)
								A.LINKED = 1
								A.LOCTO = locate(src)
						src.LINKED = 1
					if(src.LINKED == 1)
						M.loc = src.LOCTO
				else
					return
		Rand2
			TYP = 2
			TO = 1
			Entered(var/mob/M)
				if(M.NPC != 0)
					if(src.LINKED == 0)
						var/where = rand(1,2)
						if(where == 1)
							src.LOCTO = locate(9,100,1)
						if(where == 2)
							src.LOCTO = locate(25,100,1)
						for(var/area/Randporters/A in world)
							if(A.TYP == src.TO)
								A.LINKED = 1
								A.LOCTO = locate(src)
						src.LINKED = 1
					if(src.LINKED == 1)
						M.loc = src.LOCTO
				else
					return
turf
	porters
		var
			X
			Y
			Z
			T
		Entered(var/mob/M)
			M.loc = locate(src.X,src.Y,src.Z)
			M << T
		icon = 'turfs.dmi'
		Ladders
			name = "Ladders"
			icon_state = "ladder"
			L1
				X = 47
				Y = 72
				Z = 1
				T = "<B> \green You are grateful to be on the surface again.. you take a deep breath and prepair yourself..</B>"
			L2
				T = "<B> \green You are grateful to be on the surface again.. you take a deep breath and prepair yourself..</B>"
				X = 19
				Y = 41
				Z = 1
		Holes
			name = "Hole"
			icon_state = "hole"
			H1
				X = 19
				Y = 88
				Z = 2
				T = "<B> \green You climb down into the sewers, a terrible smell assults your nose, you want to vomit, you can hear movement in the darkness... they know your here...</B>"
			H2
				T = "<B> \green You climb down into the sewers, a terrible smell assults your nose, you want to vomit, you can hear movement in the darkness... they know your here...</B>"
				X = 36
				Y = 93
				Z = 2
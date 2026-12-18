mob/var/list/T = list()
mob
	proc
		Cleanup()
			if(src.AP == 0)
				if(src.G == 1)
					src.G = 0
					src << "<B> \red The grenade goes of in your hand! </B>"
					src.Life -= 2
					src.Points -= 10
					var/F = new/mob/boom (src.loc)
					new/obj/splatter (src.loc)
					sleep(10)
					del(F)
					src.Tcheck()
				if(src.G != 2)
					src.G = 0
				if(src.onfire == 1)
					var/V = rand(1,5)
					if(V == 1)
						src.onfire = 0
						src << "\blue You put yourself out!"
						if(src.GUN == "FF")
							src.icon_state = "FF"
						if(src.GUN == "R")
							src.icon_state = "R"
						if(src.GUN == "GL")
							src.icon_state = "GL"
						if(src.GUN == "CS")
							src.icon_state = "CS"
						if(src.GUN == "UZI")
							src.icon_state = "UZI"
						else
							src.icon_state = "alive"
					else
						src.Life -= 1
						src << "\red You are hurt by the flames..."
						new/obj/splatter (src.loc)
						src.Tcheck()
				NOturnsdone += 1
				if(src.GUN != "CS")
					if(!src.key in Police)
						src.Acc = 3
					else
						src.Acc = 3
				if(!src.key in Police)
					src.Combat = 6
					src.Str = 5
				else
					src.Combat = 5
					src.Str = 7
				src.verbs -= /mob/Game/verb/End_Turn
				for(var/obj/Q in src.T)
					del(Q)
				world << "\red [src] finishes his turn!"
				src.isturn = 0
			else
				src << "<b>[src.AP]</b> Energy remaining."

mob
	Zombies
		proc
			Walk()
				var
					ZM = 0
				for(var/mob/PC/P in oview(6,src))
					if(P.Life >> 0)
						if(ZM == 0)
							if(src.over == 0)
								if(src.onfire == 1)
									var/dead = rand(1,7)
									if(dead == 3)
										new/obj/ash (src.loc)
										del(src)
									else
										sleep(rand(1,10))
										step_towards(src,P)
										ZM = 1
								else
									step_towards(src,P)
									ZM = 1
							if(src.over == 1)
								view(src) << "\red The [src] gets back up."
								src.over = 0
								if(src.onfire != 1)
									src.icon_state = "Z1"
								else
									src.icon_state = "on fire"
								ZM = 1
				ZM = 0
var/list/Police = list("ZeroCrash","Thief jack","Thorg","Ninja Brad","WildBlood")
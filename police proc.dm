mob
	proc
		Police(mob/src,/mob/usr)
			sleep(5)
			if(usr.isturn == 1)
				if(usr.GUN == "CS")
					var/K = rand(1,10)
					if(K == 1)
						usr.Guns -= 1
						usr << "<B><font size=1>The Chainsaw's saw breaks!</font></B>"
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
										usr.Points -= 4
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
									usr << "<B><font size=1 color=red>You set fire to [U]!!</B></font>"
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
							sleep(4)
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
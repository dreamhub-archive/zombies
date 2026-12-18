mob
	var
		Life = 3
		Alive = 5
		Range = 3
		delay = 5
		att = 0
		Attack = 0.5
	proc
		zombify()
			src << "\red <B><font size=1>You are hungry... You must feed...</B>"
			src.icon = 'Zombies.dmi'
			src.icon_state = "Z[rand(1,3)]"
			src.name = "Zombie"
			src.Life = 3
			src.immobile = 0
			src.Alive = 0

		deathcheck()
			if(src.Life <= 0)
				src.immobile = 1
				if(src.Alive != 0)
					new/obj/gore (src.loc)
				if(src.NPC == 0)
					if(src.Alive == 1)
						src << "You are dead!"
						src.Alive = 0
						src.icon_state = "dead"
						world << "\red [src] falls to the ground... dead"
						src.name = "[src]'s Corpse"
						src.zombify()
					else
						src << "You are knocked down"
						src.icon_state = "dead"
						src.zombify()
				else
					if(src.Alive == 1)
						src.icon_state = "[src.icon_state]D"
						view() << "\red [src] collapses.."
						src.name = "[src]'s Corpse"
						src.Alive = 0
					else
						return
			else
				new/obj/splatter (src.loc)
mob
	var
		NPC
	PC
		NPC = 0
		icon = 'players.dmi'
		icon_state = "alive"
		Login()
			icon = 'players.dmi'
			icon_state = "alive"
			//usr.loc = locate(11,26,1)
		//	usr.loc = locate(10,1,1)
/*		Police
			var/mob/Zombies/zombie/Z
			NPC = 1
			Life = 3
			New()
				var/EON = pick("McCoy","Phillips","Neon","Okansas","Yakahuma","Smith")
				src.name = "[src.title] [EON]"
				spawn()
					FIGHTBACK()
			proc
				FIGHTBACK()
					while(src)
						if(src.immobile != 1)
							if (Z in oview(5))
								sleep(10)
								world << "WTF??"
							else
								sleep(rand(10,20))
								world << "[Z]"
						else
							sleep(10)
							world << "MAN DOWN!"
			icon = 'NPC.dmi'
			var
				weapon
				range
				dam
				title

			NormPolice
				icon_state = "NPP"
				weapon = "Pistol"
				range = 4
				dam = 1
				delay = 4
				title = "Officer"*/
		NPC
			icon = 'NPC.dmi'
			NPC = 1
			Life = 2
			New()
				. = ..()
				src.icon_state = "NP[rand(1,4)]"
				src.name = pick("Joe","Bill","George","Kudo","Dale","Dago","Phil","Ashley","Luke","Joe","Herman","Harold","Bert","Gibson","Jake")
				if(src.name == "Luke")
					src.icon_state = "NPL"
				spawn()
					NPC()
			proc
				NPC()
					while(src)
						if(src.immobile != 1)
							step_rand(src)
							sleep(rand(10,20))
							NPC()
						else
							sleep(180)
							var/G = rand(1,2)
							if(G == 1)
								new/mob/Zombies/zombie (src.loc)
								del(src)
							if(G == 2)
								return

/*		verb
			TEST()
				usr.Life -= 1
				usr.deathcheck()
			Attack()
				if(usr.immobile == 0)
					if(att == 0)
						var/G = new/obj (usr.loc)
						step(G,usr.dir)
						for(var/mob/M in oview(0,G))
							usr.att = 1
							usr.attack(M)
							usr.att = 0
						del(G)
					else
						return
				else
					return*/


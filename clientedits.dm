world
	hub = "Thorg.ZOMBIES!"
	name = "ZOMBIES! Version 5.1"
	version = 5.1
var/Host = null
world/mob = /mob/PC
world
	view = 6
mob/var/immobile = 0
mob/var/NORTH = 0
mob/var/SOUTH = 0
mob/var/EAST = 0
mob/var/WEST = 0
mob/var/SOUTHWEST = 0
mob/var/SOUTHEAST = 0
mob/var/NORTHWEST = 0
mob/var/NORTHEAST = 0
client
	East()
		if(usr.immobile == 0)
			..()
		else
			if(usr.isturn == 1)
				usr.AP -= 1
				..()
				usr.Cleanup()
			else
				return
	West()
		if(usr.immobile == 0)
			..()
		else
			if(usr.isturn == 1)
				usr.AP -= 1
				..()
				usr.Cleanup()
			else
				return
	North()
		if(usr.immobile == 0)
			..()
		else
			if(usr.isturn == 1)
				usr.AP -= 1
				..()
				usr.Cleanup()
			else
				return
	South()
		if(usr.immobile == 0)
			..()
		else
			if(usr.isturn == 1)
				usr.AP -= 1
				..()
				usr.Cleanup()
			else
				return
	Southeast()
		if(usr.immobile == 0)
			..()
		else
			if(usr.isturn == 1)
				usr.AP -= 1
				..()
				usr.Cleanup()
			else
				return
	Southwest()
		if(usr.immobile == 0)
			..()
		else
			if(usr.isturn == 1)
				usr.AP -= 1
				..()
				usr.Cleanup()
			else
				return
	Northeast()
		if(usr.immobile == 0)
			..()
		else
			if(usr.isturn == 1)
				usr.AP -= 1
				..()
				usr.Cleanup()
			else
				return
	Northwest()
		if(usr.immobile == 0)
			..()
		else
			if(usr.isturn == 1)
				usr.AP -= 1
				..()
				usr.Cleanup()
			else
				return
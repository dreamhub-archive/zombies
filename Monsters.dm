mob
	Phantomb
		icon = 'ghost.dmi'
		density = 0
		Bump(mob/M)
			src.loc = M.loc
			if (istype(M,/mob/PC))
				M << "<B><font size=1>\blue Your heart is gripped by a chilling cold...</B>"
				M.Life -= 1
				M.Tcheck()
		Bump(atom/N)
			src.loc = N.loc
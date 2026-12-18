obj
	splatter
		icon = 'misc.dmi'
		name = ""
		icon_state = "splatter"
	gore
		icon = 'misc.dmi'
		name = ""
		icon_state = "gore"
	Corpse
		icon = 'NPC.dmi'
		name = "Corpse"
		layer = OBJ_LAYER+1
		D1
			icon_state = "D1"
		D2
			icon_state = "D2"
		D3
			icon_state = "D3"
		D4
			icon_state = "D4"
		D5
			icon_state = "D5"
		DP
			icon_state = "Dp"

turf
	fire
		icon = 'misc.dmi'
		icon_state = "fire"
		name = "Fire"
		Entered(var/mob/M)
			if(M.onfire == 0)
				if(src.icon_state == "fire")
					view() << "\red [M] is set on fire!"
					M.onfire = 1
					M.icon_state = "on fire"
turf
	icon = 'turfs.dmi'
	WallX
		name = "Wall"
		icon_state = "WALL2"
		density = 1
		opacity = 1
	Path
		name = "Floor"
		icon_state = "path2"
	Gunk
		density = 1
		name = "Gunk"
		icon_state = "gunk1"
		G2
			icon_state = "gunk2"
		G3
			icon_state = "gunk3"
		G4
			icon_state = "gunk4"
		G5
			icon_state = "gunk5"
		G6
			icon_state = "gunk6"
	Grass
		icon_state = "grass"
	Tarmac
		icon_state = "tarmac1"
		name = "Tarmac"
		tarmac2
			icon_state = "tarmac2"
		tarmac3
			icon_state = "tarmac3"
		tarmac4
			icon_state = "tarmac4"
		tarmac5
			icon_state = "tarmac5"
		tarmac7
			icon_state = "tarmac6"
		tarmac8
			icon_state = "tarmac7"
	sidewalk
		name = "Sidewalk"
		sidewalk0
			icon_state = "sidewalk0"
		sidewalk1
			icon_state = "sidewalk1"
		sidewalk2
			icon_state = "sidewalk2"
		sidewalk3
			icon_state = "sidewalk3"
		sidewalk4
			icon_state = "sidewalk4"
		sidewalk5
			icon_state = "sidewalk5"
		sidewalk6
			icon_state = "sidewalk6"
		sidewalk7
			icon_state = "sidewalk7"
		sidewalk8
			icon_state = "sidewalk8"
	Table
		name = "Table"
		density = 1
		t1
			icon_state = "table1"
		t2
			icon_state = "table2"
		t3
			icon_state = "table3"
		t4
			icon_state = "table4"
		t5
			icon_state = "table5"
		t6
			icon_state = "table6"
		t7
			icon_state = "table7"
		t8
			icon_state = "table8"
		t9
			icon_state = "table9"
	Door
		name = "Door"
		opacity = 1
		layer = 5
		d1
			icon_state = "door1"
		d2
			icon_state = "door2"
	Stool
		name = "Bench"
		density = 1
		s1
			icon_state = "stool"
		s2
			icon_state = "stool2"
		s3
			icon_state = "stool3"
		s4
			icon_state = "stool4"
		s5
			icon_state = "stool5"
		s6
			icon_state = "stool6"
		s8
			icon_state = "stool8"
		s9
			icon_state = "stool9"
	Carpet
		icon_state = "carpet"
	Chair
		name = "Chair"
		density = 1
		over
			icon_state = "fallenchair"
		over2
			icon_state = "fallenchair2"
		up
			icon_state = "upchair"
		up2
			icon_state = "chairback"
	Marble_Floor
		icon_state = "marble"
	Window
		icon_state = "window"
		density = 1
		name = "Window"
		w2
			icon_state = "window2"
		w3
			icon_state = "window3"
		w4
			icon_state = "window4"
	Rubble
		density = 1
		icon_state  = "rubble"
	Wall
		icon_state = "wall"
		density = 1
		opacity = 1
		WSwall
			name = "Wall"
			density = 0
		Iwall
			opacity = 0
			icon_state = ""
			name = "Floor"
	Floor
		icon_state = "floor"
	Helipad
		name = "Helipad"
		p1
			icon_state = "p1"
		p2
			icon_state = "p2"
		p3
			icon_state = "p3"
		p4
			icon_state = "p4"
		p5
			icon_state = "p5"
		p6
			icon_state = "p6"
		p7
			icon_state = "p7"
		p8
			icon_state = "p8"
		p9
			icon_state = "p9"

	END
		icon_state = "END"
		Entered(var/mob/M)
			if(M.NPC == 0)
				M.Endgame()
obj
	var
		NPC = 1
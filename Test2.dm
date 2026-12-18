mob
	var
		NOitems = 0
		Item1
		I1 = 0
		Item2
		I2 = 0
		Item3
		I3 = 0
		Item4
		I4 = 0
		Item5
		I5 = 0
		Acc = 3
obj
	TurnBased
		Accuboost
			icon_state = "acc"
			var
				Space

			Get()
				if(usr.isturn == 1)
					view() << "[usr] picks up an \red Accuboost Pack"
					var/C = new/obj/TurnBased/Accuboost
					if(usr.NOitems != 5)
						usr.NOitems += 1
						if(usr.I1 == 0)
							C:Space = 1
							usr:Item1 = C
							usr.I1 = 1
						else
							if(usr.I2 == 0)
								C:Space = 2
								usr:Item2 = C
								usr.I2 = 1
							else
								if(usr.I3 == 0)
									C:Space = 3
									usr:Item3 = C
									usr.I3 = 1
								else
									if(usr.I4 == 0)
										C:Space = 4
										usr:Item4 = C
										usr.I4 = 1
									else
										if(usr.I5 == 0)
											C:Space = 5
											usr:Item5 = C
											usr.I5 = 1
						del(src)
					if(usr.NOitems == 5)
						usr << "You have no room for this!"
				else
					usr << "You cannot collect equipment now."
			DblClick()
				if(src.Space)
					if(usr.isturn == 1)
						usr << "Your accuracy is improved for the rest of this turn."
						view() << "\blue [usr] uses [src]!"
						usr.Acc = 2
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
		Grenade
			var
				Space
			icon_state = "gre"
			Get()
				if(usr.isturn == 1)
					view() << "[usr] picks up a \red Grenade"
					var/C = new/obj/TurnBased/Grenade
					if(usr.NOitems != 5)
						usr.NOitems += 1
						if(usr.I1 == 0)
							C:Space = 1
							usr:Item1 = C
							usr.I1 = 1
						else
							if(usr.I2 == 0)
								C:Space = 2
								usr:Item2 = C
								usr.I2 = 1
							else
								if(usr.I3 == 0)
									C:Space = 3
									usr:Item3 = C
									usr.I3 = 1
								else
									if(usr.I4 == 0)
										C:Space = 4
										usr:Item4 = C
										usr.I4 = 1
									else
										if(usr.I5 == 0)
											C:Space = 5
											usr:Item5 = C
											usr.I5 = 1
						del(src)
					if(usr.NOitems == 5)
						usr << "You have no room for this!"
				else
					usr << "You cannot collect equipment now."

			DblClick()
				if(src.Space)
					if(usr.isturn == 1)
						if(usr.G != 2)
							src.suffix = "(Armed)"
							usr << "<B><font size=1>Click a Zombie to throw!</B></font>"
							usr.G = 1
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
							usr << "Equip pistol to throw!"
					else
						usr << "You cannot use this yet!"
		Stimpack
			icon_state = "stim"
			var
				Space
			Get()
				if(usr.isturn == 1)
					view() << "[usr] picks up a \red Stimpack"
					var/C = new/obj/TurnBased/Stimpack
					if(usr.NOitems != 5)
						usr.NOitems += 1
						if(usr.I1 == 0)
							C:Space = 1
							usr:Item1 = C
							usr.I1 = 1
						else
							if(usr.I2 == 0)
								C:Space = 2
								usr:Item2 = C
								usr.I2 = 1
							else
								if(usr.I3 == 0)
									C:Space = 3
									usr:Item3 = C
									usr.I3 = 1
								else
									if(usr.I4 == 0)
										C:Space = 4
										usr:Item4 = C
										usr.I4 = 1
									else
										if(usr.I5 == 0)
											C:Space = 5
											usr:Item5 = C
											usr.I5 = 1
						del(src)
					if(usr.NOitems == 5)
						usr << "You have no room for this!"
				else
					usr << "You cannot collect equipment now."
			DblClick()
				if(src.Space)
					if(usr.isturn == 1)
						usr << "You gain 2AP for this turn!"
						view() << "\blue [usr] uses [src]!"
						usr.AP += 2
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
						usr << "You cannot use this yet.."

		Combat_Booster
			var
				Space
			icon_state = "Str"
			Get()
				if(usr.isturn == 1)
					view() << "[usr] picks up a \red [src]"
					var/C = new/obj/TurnBased/Combat_Booster
					if(usr.NOitems != 5)
						usr.NOitems += 1
						if(usr.I1 == 0)
							C:Space = 1
							usr:Item1 = C
							usr.I1 = 1
						else
							if(usr.I2 == 0)
								C:Space = 2
								usr:Item2 = C
								usr.I2 = 1
							else
								if(usr.I3 == 0)
									C:Space = 3
									usr:Item3 = C
									usr.I3 = 1
								else
									if(usr.I4 == 0)
										C:Space = 4
										usr:Item4 = C
										usr.I4 = 1
									else
										if(usr.I5 == 0)
											C:Space = 5
											usr:Item5 = C
											usr.I5 = 1
						del(src)
					if(usr.NOitems == 5)
						usr << "You have no room for this!"
				else
					usr << "You cannot collect equipment now."
			DblClick()
				if(src.Space)
					if(usr.isturn == 1)
						usr << "Your combat stats have been slightly boosted this turn."
						view() << "\blue [usr] uses [src]!"
						usr.Combat -= 2
						usr.Str -= 2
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
						usr << "You cannot use this yet.."
mob
	var
		G = 0
		Str = 5
		Combat = 6
		Class = "Survivor"
	PC
		Life = 5
		Stat()
			if(usr.ingame in list(0,1))
				statpanel("Statistics")
				stat("[src] the [Class]",null)
				if(src.PoliceLevel == 0)
					stat(null)
				else
					stat("Police Level:",PoliceLevel)
				stat("Health:",Life)
				stat("Energy:",AP)
				stat("Strength:",Str)
				stat("Melee Score:",Combat)
				stat("Accuracy:",Acc)
				stat("","")
				stat("Ammo:",ammo)
				stat("","")
				stat("Item 1:",Item1)
				stat("Item 2:",Item2)
				stat("Item 3:",Item3)
				stat("Item 4:",Item4)
				stat("Item 5:",Item5)
				stat("Additional Weapons:","")
				stat(usr.contents)
				statpanel("Survivors")
				for(var/mob/PC/PL in roster)
					if(PL.ingame == 0)
						continue
					else
						stat("[PL] the [PL.Class]:","Score: [PL.Points]")
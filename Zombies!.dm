mob
	Zombies
		Life = 8
		Alive = 0
		var
			mob/PC/P
		proc
			Wander()
				while(src)
					if(src.immobile != 1)
						if (P in oview(5))
							if(P.Alive == 1)
								if(src.immobile == 1)
									break
								else
									sleep(rand(20,40))
									step_towards(src,P)
							else
								sleep(rand(50,90))
								if(src.immobile == 1)
									break
								else
									step_rand(src)
						else
							sleep(rand(50,90))
							if(src.immobile == 1)
								break
							else
								for(P in view(src))  .
									break
								step_rand(src)
								Wander()
					else
						sleep(180)
						src.immobile = 0
						src.icon_state = "Z[rand(1,3)]"
						src.Life = 3
						Wander()
		name = "Zombie"
		icon = 'Zombies.dmi'
		density = 1
		zombie
			icon_state = "Z1"
		zombie2
			icon_state = "Z2"
		zombie3
			icon_state = "Z3"
		zombie4
			icon_state = "on fire"
			onfire = 1
		Specter
			icon_state = ""
			name = "Specter"
/*
						if(D1 != 1)
						C = 1
					else
						if(D2 != 1)
							C =2
						else
							if(D3 != 1)
								C = 3
							else
								if(D4 != 1)
									C = 4
								else
									if(D5 != 1)
										C = 5
									else
										if(D6 != 1)
											C = 6
										else
											if(D7 != 1)
												C = 7
											else
												if(D8 != 1)
													C = 8
												else
													world << "<B>\red All players are dead... Resetting world...</B>"
													world.Reboot()
										*/
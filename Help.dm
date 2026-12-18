var
	global
		door1
		safe1
mob
	PC
		New()
			..()
			spawn(5)
				src << browse('I.htm')
obj
	Fountain
		density = 1
		icon = 'turfs.dmi'
		icon_state = "fountain"
	Plot
		name = "File"
		icon = 'misc.dmi'
		icon_state = "file"
		var
			T
			pg
		verb
			Get()
				set src in oview(0)
				set category = "Actions"
				if(usr.isturn == 1)
					view() << "[usr] collects \red [src]"
					usr << "You read the document."
					usr << "[T]"
					usr << "\blue You gain [src.pg] points!"
					usr.Points += src.pg
					del(src)
				usr << "You cant collect this yet!"

		Pr1
			name = "Police Report 1"
			T = "<B>17/9/98</B> - Reports of grave-robbing have been squashed by order of mayor, Case has been closed"
			pg = 20
		Mr
			name = "Armoury Report"
			T = "<B>19/9/98</B> - All weapons have been taken out of the armoury since Jacksons murder occured, 1 Flamethrower is unaccouted for."
			pg = 25

		Di1
			name = "Delmond's Diary"
			T = "<B>1/10/98</B> - All those scientist guys are leaving town... do they know something we dont?"
			pg = 15

		Lh
			name = "Drew's Diary"
			T = "<B>8/10/98</B> - We lost O'neil and McClurg last night, me, Delmond and Ashley are gonna try and seal the Lab entrance tonight.."
			pg = 5
		Lh2
			icon_state = "tape"
			name = "Drew's Tape"
			T = "A gruff voice says. <B>9/10/98</B> - we rushed past the Dead in the parking lot and opened the secret entrance to the lab, we succesfully blocked up the elevator, ..Desmond are you alright?, Desmond?? ... AIEEE!, the tape cuts off at this point."
			pg = 30
		SW
			name = "Phonse's report"
			T = "Placed Holo-emitters at requested locations, I await my payment."
			pg = 20
		MR
			name = "Mayor's memo"
			Get()
				set src in oview(0)
				set category = "Actions"
				if(usr.isturn == 1)
					view() << "[usr] collects \red [src]"
					usr << "You read the document."
					usr << "Weapons have been stockpiled, i'm leaving town, I advise you to do the same Susan the Police are clueless we can make a perfect getaway the helipad code is [E2]."
					usr << "\blue You gain [src.pg] points!"
					usr.Points += src.pg
					del(src)
				usr << "You cant collect this yet!"
			pg = 20
		N1
			name = "Note"
			T = "Sewers have been covered, apply to the mayor's office for further details.."
			pg = 5
		C
			name = "Message"
			T = "Congratulations! you made it to the lab, nothing here right now... come back later..."
			pg = 100
		CD1
			name = "Jacksons Note."
			pg = 10
			Get()
				set src in oview(0)
				set category = "Actions"
				if(usr.isturn == 1)
					view() << "[usr] collects \red [src]"
					usr << "You read the document."
					usr << "The page is stained with blood in places. One bit me I've not got long left.. the locker code is [E1]"
					usr << "\blue You gain [src.pg] points!"
					usr.Points += src.pg
					del(src)
				usr << "You cant collect this yet!"
		OR
			name = "Biologist's Report"
			T = "<B>2/10/98</B> Several of the test creatures escaped today, after a 10 day incubation period they will become active, while so they will be invincible, luckily they expire quickly.. I reccomend we evacuate the city till all have been re-captured."
			pg = 23
		OR2
			name = "RE. Biologist's Report"
			T = "Application for city's evacuation- DENIED, The police force must be left in the dark."
		LMA
			name = "Helicopters Black Box"
			icon_state = "BB"
			T = "<B>*Whirling Helicopter blades can be heard in the background*</B> Mayor. I said GO!, NOW!, Phonse. But sir Susan isn't here yet., Mayor. Forget that bitch go NOW!, <B>*creaking sound as helicopter takes off*</B>, Mayor. And good riddance.. Phonse. AIEE!, Mayor. What the fuck? where the hell did that come from.., <B>*Sounds of spiraddic gunfire*</B>, Mayor. Phonse you bastard.. ungh.. <B>*Helicopter blades begin to slow down*</B> Mayor. Shit.. <B>*A large explosion can be heard*</B> The Blackbox cuts off..."
			pg = 50
		MIS
			name = "Escape Plan"
			T = "<B>The file contains 2 envelopes, one has been opened and its contents gone the other is marked \"Route 2\"*</B> Route 2. Tri-Optimum Lab escape system."
			pg = 25
			Get()
				usr << "On the back of the note the number [E3] is written.."
				..()
		CAR
			name = "Locksmith's Report"
			T = "<B>2/10/89</B> A keycard lock has been applied to the secondary helipad doors by request of the mayor, Keyacard may be procured at the Police department."
			pg = 10
		CAR2
			name = "Jackson's Note."
			T = "I've hidden the helipad card in the Police safe, the only safe way to get to it is through the sewers.."
			pg = 10
var
	Votes = 0
	Voting = 1
mob
	var
		AFK = 0
		Voted = 0
	verb
		Vote_to_Start()
			set category = "Action"
			if(usr.Voted == 0)
				usr.Voted = 1
				world << "<font size=1><b>[src] voted to start!</font>"
				Votes++
				var/tmp/People = 0
				for(var/mob/M)
					if(M.client)
						People++
				if(Votes >= round(People/2))
					GameMode()
					if(NOplayersIG != 0)
						for(var/mob/PC/PL in roster)
							PL << "<B>\red The Horror Begins....</B>"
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
						world << "\blue <B>The Game has begun!</B>"
						TakeTurnProc()
						world.turns()
						Voting = 1
						for(var/mob/M)
							if(M.client)
								M.verbs -= /mob/verb/Vote_to_Start
					else
						for(var/mob/M)
							if(M.Voted == 1)
								M.Voted = 0
						Votes = 0
						usr << "<B><font size=1>There are no players in the lobby, wait for players to join.</B></font>"
		Say(msg as text)
			set category = "Actions"
			set desc = "Role Play in game.."
			var/F = copytext(msg,1,2)
			var/G = copytext(msg,1,5)
			if(F == "*")
				var/T = copytext(msg,2,0)
				world << "<font color=purple><B>-[usr]</B> [T]-"
			else if(G == "OOC ")
				var/Q = copytext(msg,4,0)
				world << "[usr] OOC: <font color=purple> [Q]"
			else
				world << "<B>[usr]</B>: <font color=green>[msg]</font>"
		AFK()
			set category = "Actions"
			if(usr.AFK == 0)
				world << "<B>\blue [usr] is AFK!</B>"
				usr.AFK = 1
			else
				world << "<B>\blue [usr] is Back!</B>"
				usr.AFK = 0
		Who()
			set category = "Actions"
			usr << "<font size=1><b>All Non-Players.</font></b>"
			for(var/mob/M)
				if(M.client)
					if(M.Playing == 0)
						usr << "	<font size=1>-[M] \[[M.key]]</font>"
			usr << "<font size=1><b>All Players.</font></b>"
			for(var/mob/M)
				if(M.client)
					if(M.Playing == 1)
						usr << "	<font size=1>-<b>[M]</b> the <b>[M.Class]</b> \[[M.key]]</font>"
		Help()
			set category = "Actions"
			src << browse('I.htm')
mob/var/ingame
mob/var/Woc
mob/verb/Observe()
	set category = "Action"
	if(usr.ingame == 0)
		var/list/Playerlist = new()
		for(var/mob/N)
			if(N.client)
				if(N.Playing)
					Playerlist += N
		var/mob/N = input(src,"Who will you Observe?","Observe")as null|mob in Playerlist
		if(!N)
			return
		if(N.ingame == 1)
			usr.client.eye = N
			usr.client.perspective = N
		else
			usr << "Can't view players not in game!"

mob/verb/View_Self()
	set category = "Action"
	if(usr.ingame == 0)
		usr.client.eye = usr
		usr.client.perspective = usr
mob
	var
		Playing = 0
Beach Events by Sarokcat begins here.

"Adds a series of random events to Flexible Survival located at or focusing on the beach."

Section 1 - Beach bum

Table of GameEventIDs (continued)
Object	Name
Beach Bum	"Beach Bum"

Beach Bum is a situation.
ResolveFunction of Beach Bum is "[ResolveEvent Beach Bum]".
Sarea of Beach Bum is "Beach".

to say ResolveEvent Beach Bum:
	if Resolution of Beach Bum is 0:
		say "     Traveling along the rough beach, you hear a voice call out to you from nearby, turning you see what seems to be a rough figure sitting outside a small tent on the edge of the beach. The tent is surrounded by what seems to be a large pile of junk, partially covered in sand, and the figure itself is so covered in rags and a multitude of various different pieces of clothing that its true form is impossible to determine.";
		say "     The strange person calls out to you again, and against your better judgment you move a bit closer, until a normal conversation is possible. In a raspy, hard to understand voice, the figure explains that they live here, scavenging useful items from the beach and trading for food and other items. Apparently the scavenging has been good lately, with all sorts of strange and unusual items washed up along the beach. Unfortunately, the people he usually deals with for food have all pretty much become too changed to deal with, and he was wondering if you would be willing to take their place doing some trading for him.";
		if Player consents:
			LineBreak;
			say "     The strange bum seems rather happy to hear it, and you imagine he is smiling underneath all that cloth as he offers you a bit of something to take away with you as a sign of your partnership... admittedly not something you would usually have chosen for yourself though, but it would be rude to refuse.";
			let bumtrade be a random number from 1 to number of filled rows in the Table of Random Critters;
			choose row bumtrade from the Table of Random Critters;
			if there is a loot entry and loot entry is not empty and lootchance entry > 0:
				ItemGain loot entry by 1;
			else:
				ItemGain dirty water by 1;
			now Resolution of Beach Bum is 1; [player traded]
		else:
			LineBreak;
			say "     The bum seems to sigh sadly, as he waves you on your way, you get the feeling you probably won't be seeing him around here much longer...";
			now Resolution of Beach Bum is 99; [disinterest]
			now Beach bum is resolved;
	else:
		say "     Traveling along the long beach you once again see the strange pile of junk and bits of ship wreckage that mark the location of the strange beach bum. Recalling your bargain with the strange person, you trudge over to see if you have anything he might want to trade for.";
		if chips is owned:
			say "     Spying something he definitely wants, the beach bum moves more swiftly than you would normally have given him credit for, snatching your package of chips, and ripping it open before you can say a word. In seconds it is stuffing chips into its mouth, pieces of chips flying everywhere and covering its cloth wrappings in bits of chip and grease. Glancing up from its gruesome feast, the bum seems almost embarrassed as it offers you several items from its strange hoard.";
			ItemLoss chips by 1;
			let bumtrade be a random number from 1 to number of filled rows in the Table of Random Critters;
			choose row bumtrade from the Table of Random Critters;
			if there is a loot entry and loot entry is not empty and lootchance entry > 0:
				ItemGain loot entry by 1;
			else:
				ItemGain dirty water by 1;
			let bumtrade be a random number from 1 to number of filled rows in the Table of Random Critters;
			choose row bumtrade from the Table of Random Critters;
			if there is a loot entry and loot entry is not empty and lootchance entry > 0:
				ItemGain loot entry by 1;
			else:
				ItemGain dirty water by 1;
		else if food is owned:
			say "     Glancing through your stuff, the bum seems somewhat happy to have found some spare food, which they quickly swipe, before offering you a small item from their beach findings.";
			ItemLoss food by 1;
			let bumtrade be a random number from 1 to number of filled rows in the Table of Random Critters;
			choose row bumtrade from the Table of Random Critters;
			if there is a loot entry and loot entry is not empty and lootchance entry > 0:
				ItemGain loot entry by 1;
			else:
				ItemGain dirty water by 1;
		else:
			say "     After taking a look at what you have available, the strange bum sighs and shakes its cloth wrapped head sadly, apparently finding nothing edible amongst your offerings. The strange creature waves you away, and feeling somewhat relieved, you continue along the beach.";

Section 2 - Flotsam bits

Table of GameEventIDs (continued)
Object	Name
Flotsam Bits	"Flotsam bits"
Flotsam Bits	"Flotsam Bits"

Flotsam Bits is a situation.
ResolveFunction of Flotsam Bits is "[ResolveEvent Flotsam Bits]".
Sarea of Flotsam Bits is "Beach".

to say ResolveEvent Flotsam Bits:
	say "     Wandering along the beach, you spy a small pile of flotsam washed up on the beach. Approaching cautiously, everything seems safe enough, so you spend a moment searching through the detritus. The only thing of use that you turn up is a sea hardened bit of wood that could possibly serve as a giant club. It is a large log of driftwood with several branch stubs protruding from it. A couple are placed such that you could swing it like a massive club or battering ram. Despite its time in the salt water, the wood is unusually hard, reminding you of the giant tree creatures you've spotted in the city. Shrugging, you take the bit of wood with you and continue along the beach.";
	ItemGain flotsam club by 1;
	now Flotsam Bits is resolved;

[flotsam club moved to Core Mechanics/Weapons.i7x]

Section 3 - Strange tide

Table of GameEventIDs (continued)
Object	Name
Strange Tide	"Strange tide"
Strange Tide	"Strange Tide"

Strange Tide is a situation.
ResolveFunction of Strange Tide is "[ResolveEvent Strange Tide]".
Sarea of Strange Tide is "Beach".

to say ResolveEvent Strange Tide:
	say "     Walking along the beach, you notice a strange roiling of the tide. Not far out in the water, pausing to look for a minute, it seems almost as if the tide is being disturbed from below. Closer inspection reveals that you can almost see something large moving around down there, or perhaps several somethings moving together. Realizing how vigorously whatever is down there must be moving, you decide to continue on your way before it notices you.";
	now Strange Tide is resolved;

Section 4 - Strange wave

Table of GameEventIDs (continued)
Object	Name
Strange Wave	"Strange wave"
Strange Wave	"Strange Wave"

Strange Wave is a situation.
ResolveFunction of Strange Wave is "[ResolveEvent Strange Wave]".
Sarea of Strange Wave is "Beach".

when play begins:
	add Strange Wave to BadSpots of FemaleList;
	add Strange Wave to BadSpots of FurryList;

to say ResolveEvent Strange Wave:
	say "     Strolling along the water's edge, the cool foam washes over your ankles with each receding wave, leaving a refreshing tingle on your skin. The vast expanse of the ocean stretches out before you, its rhythmic murmurs a familiar comfort. This stretch of beach, nestled against the fragmented urban landscape, offers a temporary reprieve from the city's chaotic reality, a place where the air, thick with the tang of salt, can momentarily clear the nanite-induced haze of daily survival. You pick up a polished shell, admiring its iridescent sheen, feeling the quiet solitude of the moment. Suddenly, a strange, guttural groan, deep and resonant, echoes across the water, cutting through the peaceful lapping of the waves. Your head snaps up, eyes scanning the horizon. A flash of movement catches your attention: far out, just beyond the breaking surf, the merest hint of a sinuous, scaled neck arcs above the waves as a reptilian head glances briefly in your direction. Then, with an almost concussive force, a massive wave surges from that very spot, rushing towards the shore with alarming speed.";
	say "[line break]     [bold type]You should...[roman type][line break]";
	let Strange_Wave_Choices be a list of text;
	add "Brace. It's just water, right?!" to Strange_Wave_Choices;
	add "RUN. Better safe than sorry." to Strange_Wave_Choices;
	let Strange_Wave_Choice be what the player chooses from Strange_Wave_Choices;
	LineBreak;
	if Strange_Wave_Choice is:
		-- "Brace. It's just water, right?!":
			say "     A stubborn resolve sets in as the thought 'It's just water, right?!' ghosts about your mind, even as the monstrous size of the approaching wave suggests otherwise. Digging your heels into the wet sand, you brace for impact, adopting a wide stance, arms slightly bent, ready to absorb the inevitable crash. The rhythmic thud of the ocean, usually calming, now sounds like a drumbeat of impending force. You squint against the glare, focusing on the incoming wall of water, a strange mix of apprehension and defiance hardening your features. The wave crashes over you with immense force, knocking the breath from your lungs. You reel, completely submerged for a disorienting moment, the roaring surf enveloping you.";
			say "     As the water recedes, leaving you soaked and sputtering, you shake your head, blinking away the stinging salt. Your entire body is drenched, but it's not just clear seawater clinging to you. A surprising amount of frothy, iridescent green 'sea foam' stays behind as a residue, a thick, slick film clinging to your skin, hair, and clothes. An immediate, deep heat spreads across your exposed flesh, an unsettling haziness begins to cloud your mind, and a profound, visceral hunger stirs within you, an echo of a primal passion you didn't even know existed, as the tingling sensation intensifies.";
			infect "Feral Sea Dragon";
		-- "RUN. Better safe than sorry.":
			say "     Without a second thought, you pivot and break into a frantic sprint. Your feet pound against the wet sand, digging in for traction as you put as much distance as possible between yourself and the churning surf. The salty mist still clinging to your skin feels less like a tingle and more like a warning now, urging you onward. Your lungs burn with the exertion, but the image of that serpentine neck and the immense wave fuels your flight. You don't dare look back, focusing solely on the higher, drier ground, putting the inexplicable encounter and the unsettling feeling it left behind firmly in your past.";
	now Strange Wave is resolved;

Section 5 - Smashed boat

Table of GameEventIDs (continued)
Object	Name
Smashed Boat	"Smashed boat"
Smashed Boat	"Smashed Boat"

Smashed Boat is a situation.
ResolveFunction of Smashed Boat is "[ResolveEvent Smashed Boat]".
Sarea of Smashed Boat is "Beach".

to say ResolveEvent Smashed Boat:
	say "     Walking along the surf-swept shoreline, the rhythmic crash of the waves is accompanied by the hollow groaning of fiberglass under stress. Out a few dozen yards, where the sandbar drops off into deeper water around the rocks, a thirty-foot fiberglass sailboat is wedged onto an outcropping of jagged black rocks. The vessel tilts precariously with every swell, its aluminum mast snapped like a toothpick and dangling into the surf while the waterlogged sail slaps wetly against the hull. Tracing the visible flank of the boat, you spot deep gouges and scrapes scored into the white material from its collision with the reef. Right beside a sharp spur of rock, a splintered breach has punched through the middle of the hull. While most of the tear sits below the waterline, the upper section clears the surface, offering a narrow opening just large enough for someone to duck and squeeze inside.";
	say "     Pausing at the water's edge, you consider what this broken vessel represents. With the city collapsing into nanite-fueled chaos, taking to the sea was likely the desperate gamble of survivors trying to reach uninfected towns down the coast. Anyone planning a voyage like that would have packed canned rations, fresh water, and who knows what else, making the derelict hull a potential goldmine of supplies. Yet the eerie stillness hanging over the wreck raises immediate questions about safety. There are no bodies on the rocks and no signs of life on deck, leaving you to wonder whether the crew had been lost at sea, fled inland, or been claimed by something far more dangerous. Scavenging the wrecked craft could easily replenish your pack, but crawling into a flooded, half-sunken boat still feels like asking for trouble.";
	WaitLineBreak;
	say "     [bold type]What do you want to do?[roman type][line break]";
	let Boat_Initial_Choices be a list of text;
	add "Try to climb on deck, using the fabric of the sail as handholds." to Boat_Initial_Choices;
	add "Wade through the shallow water and slip inside through the hole." to Boat_Initial_Choices;
	add "Swim around it to get a better view first, from all angles." to Boat_Initial_Choices;
	add "Yeah, you're not going anywhere near that thing. Just keep walking." to Boat_Initial_Choices;
	let Boat_Initial_Choice be what the player chooses from Boat_Initial_Choices;
	if Boat_Initial_Choice is:
		-- "Swim around it to get a better view first, from all angles.":
			LineBreak;
			say "     Wading deeper into the cool surf, the sandy bottom drops away beneath your feet, forcing you to swim the remaining distance around the jutting rocks. The new viewing angle reveals disturbing details that were not visible from the beach. The gouges scoring the hull are not random collisions with stone; they form deliberate, parallel tracks that align into the terrifying pattern of massive claws. In several spots along the waterline, heavy talons punched jagged holes straight through the thick fiberglass where the craft was held in a crushing grip. As you round the stern, the most unsettling feature comes into view: a wide, suspiciously rounded hole bored cleanly through the back wall, its jagged, inward-punched edges actively weeping thick ropes of white gunk that drift like milky ribbons through the seawater.";
			say "     As you tread water by the stern, it doesn't take a genius to figure out what happened. Some colossal, truck-sized leviathan must have surfaced behind the fleeing vessel, seized the thirty-foot hull in its claws, and treated the stern like a personal sex toy, pumping an insane amount of cum into the cabin before discarding the wreckage on the reef. A cold chill grips your chest as you imagine the nightmare experienced by anyone trapped inside during that messy violation. Kicking your way back to the shallows, your feet hit solid sand, leaving you on the beach staring back at the quiet, violated wreck.";
			now Resolution of Smashed Boat is 1; [storing the knowledge of the gunk]
			say "     [bold type]Knowing what kind of mess stains the interior, how will you proceed?[roman type][line break]";
			let Boat_Recon_Choices be a list of text;
			add "Try to climb on deck, using the fabric of the sail as handholds." to Boat_Recon_Choices;
			add "Wade through the shallow water and slip inside through the hole." to Boat_Recon_Choices;
			add "Yeah, you're not going anywhere near that thing. Just keep walking." to Boat_Recon_Choices;
			let Boat_Recon_Choice be what the player chooses from Boat_Recon_Choices;
			if Boat_Recon_Choice is:
				-- "Try to climb on deck, using the fabric of the sail as handholds.":
					LineBreak;
					Boat_Deck_Path;
				-- "Wade through the shallow water and slip inside through the hole.":
					LineBreak;
					Boat_Side_Path;
				-- "Yeah, you're not going anywhere near that thing. Just keep walking.":
					LineBreak;
					Boat_Immediate_Leave;
		-- "Try to climb on deck, using the fabric of the sail as handholds.":
			LineBreak;
			Boat_Deck_Path;
		-- "Wade through the shallow water and slip inside through the hole.":
			LineBreak;
			Boat_Side_Path;
		-- "Yeah, you're not going anywhere near that thing. Just keep walking.":
			LineBreak;
			Boat_Immediate_Leave;

to Boat_Deck_Path:
	say "     Wading through the knee-deep shallows, you approach the port side of the stranded cruiser to inspect the steep, smooth fiberglass. The deck sits several feet above the water at an awkward tilt, offering no ladder or obvious footholds. Your only viable path up is the fallen mast and the heavy canvas sail draped over the lifelines. The thick canvas is soaked with seawater and heavy with tangled rigging, but if you can maintain your grip and find traction on the wet gunwale, you should be able to haul yourself aboard.";
	let bonus be (( Dexterity of Player minus 10 ) divided by 2);
	let diceroll be a random number from 1 to 20;
	say "You roll 1d20([diceroll])+[bonus] = [special-style-1][diceroll + bonus][roman type] vs [special-style-2]12[roman type] (Dexterity Check):[line break]";
	if diceroll + bonus >= 12:
		LineBreak;
		Boat_Deck_Success_Path;
	else:
		LineBreak;
		Boat_Deck_Fail_Path;

to Boat_Deck_Repeat_Path:
	say "     Ignoring the salt stinging the fresh scrapes along your ribs and arms, you step back up to the steep port flank of the stranded sailboat. You already know how slick the tilted fiberglass is, and the barnacle-studded rocks sit right behind your heels if you slip a second time. After a steadying breath, you wind your hands tighter into the soggy canvas sail and tangled lines hanging over the lifelines. This time, you watch the wet gunwale closely, bracing for a solid foothold as you haul your bruised weight upward.";
	let bonus be (( Dexterity of Player minus 10 ) divided by 2);
	let diceroll be a random number from 1 to 20;
	say "You roll 1d20([diceroll])+[bonus] = [special-style-1][diceroll + bonus][roman type] vs [special-style-2]12[roman type] (Dexterity Check):[line break]";
	if diceroll + bonus >= 12:
		LineBreak;
		Boat_Deck_Success_Path;
	else:
		LineBreak;
		Boat_Deck_Fail_Path;

to Boat_Deck_Fail_Path:
	say "     Grabbing two fistfuls of the heavy canvas, you attempt to haul your weight up the tilted hull, but your feet slip on the slick side. The waterlogged sail pulls free from your fingers as you lose your grip, pitching backward into the churning surf. You crash heavily against the jagged, barnacle-encrusted rocks flanking the hull before splashing into the knee-deep water. Sharp stone tears at your skin, leaving burning scrapes and stinging bruises along your ribs and arms as salt water bites into the shallow cuts.";
	PlayerWounded 10;
	say "     Catching your breath in the shallows, you rub your scraped ribs and look back up at the stranded sailboat.";
	say "     [bold type]What do you want to do now?[roman type][line break]";
	let Deck_Retry_Choices be a list of text;
	if HP of Player >= 20:
		add "Shake off the pain and try climbing the sail again." to Deck_Retry_Choices;
	add "Wade through the shallow water and slip inside through the hole." to Deck_Retry_Choices;
	add "Yeah, you're not going anywhere near that thing. Just keep walking." to Deck_Retry_Choices;
	let Deck_Retry_Choice be what the player chooses from Deck_Retry_Choices;
	if Deck_Retry_Choice is:
		-- "Shake off the pain and try climbing the sail again.":
			LineBreak;
			Boat_Deck_Repeat_Path;
		-- "Wade through the shallow water and slip inside through the hole.":
			LineBreak;
			Boat_Side_Path;
		-- "Yeah, you're not going anywhere near that thing. Just keep walking.":
			LineBreak;
			Boat_Immediate_Leave;

to Boat_Deck_Success_Path:
	say "     Finding solid handholds in the heavy dacron folds, you pull yourself up over the lifelines and roll onto the canted fiberglass deck. The cockpit is remarkably clean, swept by sea breeze and salt spray, with the helm and benches thankfully undisturbed. Opening a pair of molded storage lockers under the cockpit seating, your search pays off immediately: tucked inside one of them is a sturdy orange life jacket, alongside a small insulated cooler holding three sealed bottles of dark TodtGrains Beer.";
	ItemGain life jacket by 1;
	ItemGain TodtGrains Beer by 3;
	say "     Securing the bottles into your pack, you turn toward the companionway hatch leading down into the salon. The sliding fiberglass door appears intact from the outside, though it sits wedged firmly in its tracks, likely wedged when the boat grounded hard on the rocks. The small, smoked acrylic window set into the hatch is strangely milky and opaque, offering no view into the dark interior below[if Resolution of Smashed Boat is 1]. Remembering the thick mess oozing from the ruined stern, you wonder if you really want to see the interior from close up[end if].";
	say "     [bold type]Do you want to try forcing the jammed hatch open, or take your beer and leave?[roman type][line break]";
	let Hatch_Choices be a list of text;
	add "Brace yourself and force the jammed hatch open." to Hatch_Choices;
	add "Take your loot, climb down to the rocks, and leave." to Hatch_Choices;
	let Hatch_Choice be what the player chooses from Hatch_Choices;
	if Hatch_Choice is:
		-- "Brace yourself and force the jammed hatch open.":
			LineBreak;
			let bonus be (( Strength of Player minus 10 ) divided by 2);
			let diceroll be a random number from 1 to 20;
			say "You roll 1d20([diceroll])+[bonus] = [special-style-1][diceroll + bonus][roman type] vs [special-style-2]12[roman type] (Strength Check):[line break]";
			if diceroll + bonus >= 12:
				if Resolution of Smashed Boat is 0:
					say "     Bracing against the cockpit coaming, you haul on the hatch handle with everything you have. With a loud, tearing crunch, the door breaks free and slides open. It wasn't warped fiberglass holding it fast; the entire inside of the door is plastered in a thick, rubbery crust of dried white discharge that had glued it shut, and the milky window is completely caked from within. A heavy, pungent blast of stale musk hits you straight in the face, making your stomach turn the instant you recognize the smell. Looking down into the dim salon, you find the cabin flooded waist-deep in an oddly warm, sludgy mix of cum and seawater, with dried splatters coating the ceiling and upper cabinets.";
					say "     Trying to figure out how a thirty-foot cabin ended up half-full of cum, you lean over the threshold and peer toward the back of the boat beneath the cockpit. Punched clean through the aft bulkhead and outer stern is a wide, round hole just above the waterline, its busted fiberglass edges bent inward and smeared with thick white slime. It doesn't take much imagination to put two and two together: some colossal, truck-sized creature must have seized this boat out at sea and literally fucked the cabin full through the stern before dumping it on the reef. Across the flooded salon, a sealed marine food crate sits untouched on a raised galley counter, though reaching it means dropping down into the mess below.";
					now Resolution of Smashed Boat is 1; [knows the mess inside]
				else:
					say "     Bracing against the cockpit coaming, you haul on the hatch handle with everything you have. With a loud, tearing crunch, the door breaks free and slides open, immediately explaining why the window looked so milky. The entire inside panel is plastered in a thick, rubbery crust of dried white discharge that had glued the track shut, and a heavy, stale reek of cum and saltwater hits you straight in the face. Looking down into the dim salon, its oddly warm air washes over you, and you find the floor flooded waist-deep in a sludgy soup sloshing in through the busted stern, while dried splatters coat the ceiling and upper cabinets.";
					say "     Staring down into the cramped quarters, it is all too easy to picture what anyone hiding below deck went through when that monster grabbed the boat. One second they were huddled in the dark behind a locked hatch, and the next, the stern caved inward and gallons of hot, thick cum came blasting straight across the room, coating everything in sight and flooding the floor around them. Whether they got overwhelmed right there in the cabin or somehow scrambled clear once the beast left, nobody walked away from that clean. Across the flooded salon, a sealed marine food crate sits untouched on a raised galley counter, though grabbing it means dropping straight down into the mess.";
				Boat_Cabin_Dilemma_Deck;
			else:
				LineBreak;
				say "     You haul and wrench against the handle with all your weight, but whatever is holding the door from the inside refuses to budge. The hatch remains stubbornly jammed in place. Deciding not to waste any more energy or risk making excessive noise on the open deck, you climb back down the sail into the surf with your bottles in hand.";
				Boat_Explored_Leave;
		-- "Take your loot, climb down to the rocks, and leave.":
			LineBreak;
			Boat_Explored_Leave;

to Boat_Cabin_Dilemma_Deck:
	say "     [bold type]What do you do?[roman type][line break]";
	let Cabin_Deck_Choices be a list of text;
	add "Lower yourself into the sludgy cabin to reach the storage crate." to Cabin_Deck_Choices;
	add "Close the hatch and leave with just your deck loot." to Cabin_Deck_Choices;
	let Cabin_Deck_Choice be what the player chooses from Cabin_Deck_Choices;
	if Cabin_Deck_Choice is:
		-- "Lower yourself into the sludgy cabin to reach the storage crate.":
			LineBreak;
			say "     Bracing your arms against the coaming, you lower yourself through the open hatch, dropping into the murky, sludgy flood below. The water in here is thick and goopy, sloshing against your waist as you find uncertain footing on the submerged cabin floor. Contact with the concentrated slurry sends a feverish tingle through your legs as the nanites soak in.";
			MultiInfect "Feral Sea Dragon" repeats 2;
			Boat_Crate_Scavenge;
		-- "Close the hatch and leave with just your deck loot.":
			LineBreak;
			say "     Looking down at the revolting soup filling the living quarters, you decide that no amount of canned food is worth wading through that mess. You slide the heavy hatch shut as best you can and carefully climb back down the canvas sail into the shallow surf.";
			Boat_Explored_Leave;

to Boat_Side_Path:
	say "     Wading out along the deeper flank of the sailboat, the cool ocean surf deepens until it reaches your chest. Sizing up the fractured gap at the waterline, you draw a breath, duck just low enough to clear the jagged upper edge, and slip inside the hull. Straightening up with your head and shoulders inside the boat's interior, you get an immediate, revolting look at what is waiting in here. The air is thick and muggy, while curdled blobs and floating ribbons of milky-white gunk drift lazily on the water right past your chin and cheeks. Standing in the dim, enclosed swell, there is no doubt that plenty of the viscous slime has already brushed against your exposed skin.";
	Infect "Feral Sea Dragon";
	say "     Glancing around the dim cabin, you see just how bad the mess really is. Overhead, the ceiling and upper bulkheads are coated in thick, crusty layers of dried white residue, while the lower half of the salon sloshes as a murky slurry, kept liquid by the seawater splashing inside. [if Resolution of Smashed Boat is 0]Looking toward the stern, you can finally see what caused this nightmare[else]Looking toward the stern, you see the cause of the would-be escapees['] nightmare[end if]: a gaping, perfectly circular hole punched clean through the back of the boat from the outside, its smoothed edges coated in heavy discharge where some colossal creature violated the vessel. Across the mess, resting on a raised galley counter safely above the sludgy waterline, sits a large, sealed plastic storage crate - tempting, but separated from you by several yards of foul milky gunk.";
	now Resolution of Smashed Boat is 1; [knows the mess inside]
	say "     [bold type]What do you do?[roman type][line break]";
	let Cabin_Side_Choices be a list of text;
	add "Haul yourself fully inside the flooded cabin to reach the storage crate." to Cabin_Side_Choices;
	add "Duck back through the hole and retreat to the beach." to Cabin_Side_Choices;
	let Cabin_Side_Choice be what the player chooses from Cabin_Side_Choices;
	if Cabin_Side_Choice is:
		-- "Haul yourself fully inside the flooded cabin to reach the storage crate.":
			LineBreak;
			say "     Bracing your palms against the jagged fiberglass edges of the breach, you duck slightly to squeeze the rest of yourself through the gap and into the flooded cabin. Finding solid footing on the submerged floorboards, you wade deeper into the dim interior. Away from the cool surf washing through the hull, the liquid turns into a thick and goopy slurry that sloshes heavily against your midsection, the concentrated fluid coating your skin in an uncomfortably slick layer.";
			MultiInfect "Feral Sea Dragon" repeats 2;
			Boat_Crate_Scavenge;
		-- "Duck back through the hole and retreat to the beach.":
			LineBreak;
			say "     Deciding that you have already pressed your luck enough by simply poking your head inside, you push away from the jagged fiberglass, submerging beneath the surface to slip back out into the clean ocean surf.";
			Boat_Explored_Leave;

to Boat_Crate_Scavenge:
	let bonus be (( Dexterity of Player minus 10 ) divided by 2);
	let diceroll be a random number from 1 to 20;
	say "You roll 1d20([diceroll])+[bonus] = [special-style-1][diceroll + bonus][roman type] vs [special-style-2]12[roman type] (Dexterity Check):[line break]";
	if diceroll + bonus >= 12:
		LineBreak;
		say "     Your footing slips over the slimy, submerged floorboards, but you manage to throw an arm out against a teak bulkhead, catching your balance and keeping your head safely above the stagnant muck.";
	else:
		LineBreak;
		say "     Your feet slide out from under you on the slick, gunk-covered floorboards. You plunge headfirst into the sludgy slurry with a loud splash, sputtering as the viscous, musky fluid coats your face, neck, and shoulders. You scramble frantically back to your feet, coughing and wiping the foul sludge from your eyes as the heavy exposure makes your skin tingle with an intense, invasive warmth.";
		MultiInfect "Feral Sea Dragon" repeats 2;
	say "     Reaching the raised galley counter, you pop the heavy yellow latches on the marine storage box. The rubber gasket did its job, keeping the interior pristine and bone-dry. Working quickly, you scoop out four sealed ration packs and three bottles of fresh water, stowing them securely into your pack without letting a single drop of the surrounding grime contaminate the haul.";
	ItemGain food by 4;
	ItemGain water bottle by 3;
	WaitLineBreak;
	say "     Deciding on the easiest way out of this mess, you wade over to the torn breach in the side of the hull, duck low through the jagged opening, and slide smoothly out into the surf, letting the cool ocean wash the worst of the gunk from your body.";
	Boat_Explored_Leave;

to Boat_Immediate_Leave:
	if Resolution of Smashed Boat is 1:
		say "     Having seen the massive claw marks and the oozing breach in the stern for yourself, you decide you have pushed your luck far enough here. Whatever colossal beast turned this boat into a makeshift sex toy might still be lurking out in the deeper water, and no amount of scavenged supplies is worth running into it. Shaking your head, you make your way back onto the dry sand and leave the violated wreck behind.";
		now Resolution of Smashed Boat is 99; [saw the outside/stern, avoided the inside]
	else:
		say "     Deciding that messing with an abandoned wreck during the nanite apocalypse is just asking for trouble, you turn away from the stranded sailboat and head back down the sandy beach to continue on your way.";
		now Resolution of Smashed Boat is 100; [never saw the inside or stern, avoided]
	now Smashed Boat is resolved;

to Boat_Explored_Leave:
	say "     Splashing your way back onto the dry sand, you take a moment to look back at the broken sailboat groaning against the reef. The shattered mast and flapping canvas look desolate against the shoreline, and you cannot help but wonder what ultimately became of the people who originally stocked that vessel, hoping to escape the city's madness only to [if Resolution of Smashed Boat is 1]run straight into an apex predator[else]have their escape end in a wreck on the beach[end if].";
	if Resolution of Smashed Boat is 1:
		now Resolution of Smashed Boat is 2; [resolved, knows what was inside]
	else:
		now Resolution of Smashed Boat is 3; [resolved, never saw the inside]
	now Smashed Boat is resolved;

Section 6 - Dragon voyeurism

Table of GameEventIDs (continued)
Object	Name
Dragon Voyeurism	"Dragon voyeurism"
Dragon Voyeurism	"Dragon Voyeurism"

Dragon Voyeurism is a situation.
ResolveFunction of Dragon Voyeurism is "[ResolveEvent Dragon Voyeurism]".
Sarea of Dragon Voyeurism is "Beach".

when play begins:
	add Dragon Voyeurism to BadSpots of FemaleList;
	add Dragon Voyeurism to BadSpots of MaleList;
	add Dragon Voyeurism to BadSpots of FurryList;

to say ResolveEvent Dragon Voyeurism:
	say "     The salty tang bites at your tongue, a sharp, invigorating contrast to the stale air of the ravaged city behind you. Each grain of warm sand beneath your feet offers a soft crunch, a small, grounding sound against the vast, indifferent expanse of the ocean. While the city has been forever changed since the nanite transformations started to tear any sense of normalcy apart, this stretch of coastline feels like a peculiar sanctuary. Scattered across the sand, a few transformed beings - an oversized crab-woman trying to balance a beach ball on her pincers, a couple of furry otter-men dozing on faded towels - create a semblance of bizarre normalcy. It's not the battlefield many other districts have become, but a pervasive tension still hums beneath the surface, a constant reminder that this altered world offers no true haven.";
	say "     Rounding a gentle curve in the coastline, where the beach narrows into a small, secluded cove, the tranquil rhythm is violently shattered. The concussive sound of heavy splashing, a furious churning of water, echoes from the hidden alcove. It's an unnatural noise, far too violent for mere waves. Curiosity overriding caution, you move forward quickly, taking a few quiet steps before carefully peeking around the jutting rock formation that creates the cove. Your breath catches, and your eyes widen at the shocking tableau. Partially submerged in the churning shallows, a truly massive male sea dragon, its blue and white scales glistening wetly, pins a human diver beneath its immense weight. The diver's wetsuit is brutally torn open, ripped aside by powerful claws, leaving her breasts exposed and heaving. Her legs are wrapped around the dragon's scaled flank, pulling him deeper, as his thick, purple cock plunges repeatedly into her, a primal rhythm already driving her to ecstatic gasps. Her body, already beginning to expand and subtly scale, writhes against him, nanite-fueled horniness evident in her desperate movements.";
	say "[line break]     [bold type]It is clearly far too late to intervene, so you're left with options to...[roman type][line break]";
	let Dragon_Voyeurism_Choices be a list of text;
	add "Watch. Live dragon porn is hot!" to Dragon_Voyeurism_Choices;
	add "Leave. This isn't something you want to see." to Dragon_Voyeurism_Choices;
	let Dragon_Voyeurism_Choice be what the player chooses from Dragon_Voyeurism_Choices;
	LineBreak;
	if Dragon_Voyeurism_Choice is:
		-- "Watch. Live dragon porn is hot!":
			say "     The woman's face, already flushed and contorted with pleasure, is a canvas of pure ecstasy as the massive dragon thrusts into her, his immense purple cock stretching her to unimaginable limits. Her happy cries, ragged and raw, blend with the deep, guttural grunts of the male, creating a primal symphony that ignites a fire in your own loins. The strong musk of their mating, heavy and animalistic, permeates the air, a scent that seems to burrow into your very being, awakening a deep, carnal excitement you hadn't known you possessed. You find yourself utterly unable to move, your eyes locked onto the strangely erotic, horrifying, and utterly compelling scene unfolding before you, even as your hands begin an almost involuntary journey over your own aroused body. The initial caution you felt begins to melt away, replaced by an almost hypnotic fascination.";
			say "     With each powerful plunge, the male dragon's hips collide with hers, sending sprays of foamy water and slick body fluids flying into the air. The sounds are wet, explicit, and utterly captivating. Her cooing and writhing grow more frantic, her small, human frame seeming to stretch and expand under the relentless assault as the profound changes continue sweeping over her. Patches of her skin ripple, scales starting to emerge along her thighs and belly, blending with the expanding flesh around her pussy. The size difference, initially so stark, begins to lessen with alarming speed, her body swelling to better accommodate the colossal penetration. She arches her back, roaring a guttural cry of pure, nanite-fueled abandon, her legs clenching around the scaled flank of her massive partner, urging him deeper still.";
			WaitLineBreak;
			say "     You move closer, drawn by an irresistible force, your feet sinking silently into the soft sand. The sounds and smells intensify, surrounding you, consuming your senses. You are halfway over the dune now, fully exposed, but utterly heedless of any danger, lost in the spectacle. The dragon's deep thrusts become a frenzy, his grunts turning into ragged bellows as he nears his climax. The woman's transformation accelerates, her human features blurring into something distinctly reptilian, her limbs elongating, fingers thickening into claws, her eyes glowing with a feral, draconic intensity. Her cries are no longer fully human, but a nascent dragoness's roar, echoing her mate's as she convulses under his powerful body, her pussy gripping him with unimaginable force.";
			say "     Finally, the sea dragon bellows, a deep, resonant roar that shakes the very air, as he spills his seed into what was just moments ago a human diver. The colossal load floods her, her newly formed body clenching around him, absorbing the potent fluid. Her roar of ecstatic release joins his, a triumphant duet of bestial pleasure. She is now utterly indistinguishable from any of the other female sea dragons, her transformation complete. The two stay there in the low surf for a minute, shuddering violently, their bodies locked in a final embrace of spent pleasure. The only sounds are their ragged breathing and the gentle lapping of the waves.";
			WaitLineBreak;
			say "     The male sea dragon slowly pulls out, his purple cock, still dripping with her fluids and his own, sliding free with a loud, wet schlorp. He drags his immense bulk back into the deeper surf, his powerful tail fin propelling him forward with a majestic ease. The newly made dragoness, her scales still glistening, looks around for a minute, a flicker of confusion in her now draconic eyes, before her gaze locks onto his retreating form. A primal instinct seems to take over. She lets out a triumphant, eager squall, then quickly dives into the surf after him, her powerful new body swimming with astonishing speed to catch up to the beast that changed her, and now undeniably owns her.";
			say "     You gasp, a strange mixture of relief and keen disappointment washing over you as they vanish into the waves. But the sense of an ending is fleeting; an undeniable, desperate urge grips you. You run, scrambling over the dune, heedless of the shifting sand, racing towards the water's edge. Your eyes strain, wanting to catch one last glimpse, to hold onto the raw, primal energy they radiated. As you reach the surf, the receding tide brings with it a frothy, shimmering green foam - the residual cum from their intense mating, churned by the waves. It washes over your exposed legs and arms, coating your skin in a strangely warm, slick film. An immediate, deep heat spreads through your limbs, an unsettling haziness begins to cloud your mind, and a profound, visceral hunger stirs within you, an echo of the primal passion you just witnessed, clinging to you with the scent and residue of their ecstatic union.";
			raise Player Libido by 30;
			MultiInfect "Feral Sea Dragon" repeats 3;
		-- "Leave. This isn't something you want to see.":
			say "     You quickly avert your gaze, the shocking sight burning behind your eyelids. This isn't a scene you wish to witness, let alone linger near. The primal sounds of wet flesh meeting wet scales, the diver's ecstatic cries, and the deep, guttural grunts of the dragon are already too much, too unsettling, too loud. Turning swiftly, you put your back to the horrifying display, quickening your pace along the beach. The sand beneath your feet grinds with renewed urgency as you try to outrun the echoes of transformation and unchecked desire. Even as you put distance between yourself and the secluded cove, the sounds persist. The waves still crash, but beneath them, carried on the salty breeze, you can still faintly hear the diver's high-pitched moans, mingling with deeper, animalistic growls of pleasure until you're finally out of earshot.";
	now Dragon Voyeurism is resolved;

Section 7 - relaxing scene

Table of GameEventIDs (continued)
Object	Name
Relaxing Scene	"relaxing scene"
Relaxing Scene	"Relaxing Scene"

Relaxing Scene is a situation.
ResolveFunction of Relaxing Scene is "[ResolveEvent Relaxing Scene]".
Sarea of Relaxing Scene is "Beach".

to say ResolveEvent Relaxing Scene:
	say "     Moving along down the silent beach, a glint on the water catches your attention. You immediately realize that it was just a flash of light on the water, but the view is so impressive you stop and stare anyways. The sounds of the soft waves lapping the beach, the reflected glow of the light on the water, the crisp clean air, it all makes for such an idyllic and relaxing scene that you feel refreshed and happier after even just a moment of standing their soaking it all in..";
	SanBoost 20;
	now Relaxing Scene is resolved;

Section 8 - Plundered boat

Table of GameEventIDs (continued)
Object	Name
Plundered Boat	"Plundered boat"
Plundered Boat	"Plundered Boat"

Plundered Boat is a situation.
ResolveFunction of Plundered Boat is "[ResolveEvent Plundered Boat]".
Sarea of Plundered Boat is "Beach".

to say ResolveEvent Plundered Boat:
	say "     Walking along the beach, you spot the bow of a twenty-foot fiberglass motorboat sticking up out of the shallow surf a short distance from the tide line. Grounded on a sandbank and tilted heavily to one side, the open-hull runabout has no cabin or below-decks, leaving its battered console and seating exposed to the open air. Something about the listing wreck catches your eye and you can't help but feel curious if there might be anything worthwhile left inside it.";
	WaitLineBreak;
	say "     [bold type]What do you want to do?[roman type][line break]";
	let Plundered_Choices be a list of text;
	add "Wade out and haul yourself aboard to inspect the boat." to Plundered_Choices;
	add "Ignore the swamped wreck and keep walking." to Plundered_Choices;
	let Plundered_Choice be what the player chooses from Plundered_Choices;
	if Plundered_Choice is:
		-- "Wade out and haul yourself aboard to inspect the boat.":
			LineBreak;
			say "     Wading through the cool surf, you reach the tilted hull and haul yourself up onto the open deck. Even at a glance, it is obvious a brutal scuffle broke out inside the cramped twenty-foot boat before it went under. Deep scrapes mar the interior fiberglass, vinyl seat cushions lie slashed and gutted with foam spilling out, and the metal steering wheel sits badly bent and dented at the helm, as though someone was slammed forcefully against the console. Across the remaining bench seats, a heavy scatter of cum streaks the vinyl - clearly someone had a rough time out here, though it is easy enough to step around.";
			say "     Picking your way carefully over the soaked deck, you check the rest of the vessel for anything useful. Every under-seat storage compartment, glovebox, and built-in cooler has been violently ripped open and cleaned out down to the bare plastic, leaving nothing of value behind. Tucked into the corner near the dented helm, however, a scrap of torn black cloth snagged on a bent hinge catches your eye. Pulling it free, you examine what looks like a piece of a ruined bandana printed with a classic pirate skull-and-crossbones - except the skull is rendered with rows of sharp, pointed, shark-like teeth. Tossing the weird scrap aside, you climb back over the gunwale and wade to the beach to continue on your way.";
		-- "Ignore the swamped wreck and keep walking.":
			LineBreak;
			say "     Taking one look at the half-submerged open hull, you decide that getting soaked just to pick through a swamped twenty-footer is a waste of time. Turning back toward the dry sand, you leave the tilted wreck behind and continue on your way.";
	now Plundered Boat is resolved;

Section 9 - Tainted yacht

Table of GameEventIDs (continued)
Object	Name
Tainted Yacht	"Tainted Yacht"

Tainted Yacht is a situation.
ResolveFunction of Tainted Yacht is "[ResolveEvent Tainted Yacht]".
Sarea of Tainted Yacht is "Beach".

when play begins:
	add Tainted Yacht to BadSpots of HermList;
	add Tainted Yacht to BadSpots of FurryList;

to say ResolveEvent Tainted Yacht:
	say "     Moving along the nearly deserted coastline, your eyes catch the sleek silhouette of a sixty-foot yacht anchored calmly just beyond the breaking surf. Rocking gently with the tide, the white luxury craft shows no obvious signs of hull damage or struggle from shore. A stainless-steel boarding ladder still hangs down into the water along its starboard flank, making the swim out entirely manageable if you want a closer look.";
	WaitLineBreak;
	say " [bold type]What do you want to do?[roman type][line break]";
	let Yacht_Choices be a list of text;
	add "Swim out to the yacht and climb aboard." to Yacht_Choices;
	add "Leave the anchored yacht alone and keep walking." to Yacht_Choices;
	let Yacht_Choice be what the player chooses from Yacht_Choices;
	if Yacht_Choice is:
		-- "Swim out to the yacht and climb aboard.":
			LineBreak;
			say "     Striking out through the cool surf, you reach the yacht's flank and haul yourself up the stainless-steel boarding ladder. Stepping onto the teak aft deck, you find the scattered remnants of an abruptly derailed party. Overturned champagne flutes, crumpled swimsuits, torn shorts, and tangled silk scraps litter the damp sun loungers, accompanied by wide, drying smears of slick fluid across the cushions and fiberglass. Near the stern rail, the heavy metal cap to the yacht's freshwater reserve tank lies unscrewed and kicked aside, thick splatters of cloudy discharge coating its rim and trailing straight down into the open intake pipe.";
			say "     Sliding open the glass salon door, you step inside the spacious main cabin, greeted by the lingering scent of stale champagne and heavy animalistic musk. Pinned to a corkboard beside the navigation station, a cluster of bright Polaroids shows a smiling group of five friends clinking glasses on deck before setting sail. Across the dining table, a spiral notebook and laminated coastal charts sit spread out, filled with cheerful itinerary notes for a weekend getaway - harbor reservations, dinner plans, and tips on where to best see whales and seals.";
			WaitLineBreak;
			say "     Just down a short companionway toward the aft berths, a half-lit restroom draws your attention - its solid wood door smashed clean off its top hinge and splintered inward from the outside. Scattered across the threshold and clinging to the damp tile inside are dozens of thick, dark-green alligator scales, alongside deep claw gouges in the doorframe and dried streaks of cum across the counter. Lying in a wet corner beside the toilet is a crumpled, water-damaged sheet of notepad paper covered in shaky, smeared ink. The frantic final message from someone named Hannah recounts how Derek suddenly shifted mid-evening and mounted Tessa right on the salon sofa, sparking a chaotic frenzy outside while Hannah bolted herself in the bathroom, listening to the guttural growls, heavy thuds, and wet slapping sounds while praying they would forget about her and just go away. The shattered door leaves little doubt how her vigil ended.";
			say "     With everything that was in the galley either consumed, spoiled or inedible, all that remains are several empty, uncapped bottles rolling across the counter. Turning the brass faucet above the sink draws a steady stream from the boat's main reserve tank - the water runs faintly cloudy, carrying a subtle, iridescent sheen and an unnatural warmth from whatever dripped down the open deck fill. With no other usable rations left anywhere aboard, that compromised tap is the only supply remaining.";
			WaitLineBreak;
			say "     [bold type]What do you want to do?[roman type][line break]";
			let Yacht_Loot_Choices be a list of text;
			add "Collect the open bottles and fill them from the yacht's tainted water tank." to Yacht_Loot_Choices;
			add "Drink your fill of the water, then collect the open bottles and fill them from the yacht's tainted water tank." to Yacht_Loot_Choices;
			add "Leave the bottles behind, climb back down the ladder, and swim to shore." to Yacht_Loot_Choices;
			let Yacht_Loot_Choice be what the player chooses from Yacht_Loot_Choices;
			if Yacht_Loot_Choice is:
				-- "Collect the open bottles and fill them from the yacht's tainted water tank.":
					LineBreak;
					say "     Gathering the two open bottles that you can find the caps for from the counter, you hold them under the cloudy stream from the galley faucet until both are filled to the brim with the questionable water. After capping them securely and stowing them in your pack, you head back out to the aft deck, climb down the stainless-steel ladder, and swim smoothly through the cool surf back to shore.";
					ItemGain dirty water by 2;
				-- "Drink your fill of the water, then collect the open bottles and fill them from the yacht's tainted water tank.":
					LineBreak;
					say "     Grabbing one of the capless bottles from the counter, you fill it under the brass faucet and drink deeply, refilling it again and again until your thirst is completely quenched. The cloudy water goes down smooth and oddly warm, though it leaves a lingering, slimy, sticky film clinging across your tongue and the roof of your mouth. Once you have had your fill, you gather the two open bottles that still have matching caps nearby and hold them under the steady stream until both are filled to the brim. After twisting the caps tight and stowing them securely in your pack, you head back out to the aft deck, climb down the stainless-steel ladder, and swim smoothly through the cool surf back to shore.";
					ThirstReset;
					MultiInfect "Gator Herm" repeats 2;
					ItemGain dirty water by 2;
				-- "Leave the bottles behind, climb back down the ladder, and swim to shore.":
					LineBreak;
					say "     Leaving the open bottles and the cloudy tap untouched, you make your way back out to the aft deck, climb down the boarding ladder, and swim smoothly through the cool surf back to shore.";
				now Resolution of Tainted Yacht is 1; [boarded and explored the yacht]
		-- "Leave the anchored yacht alone and keep walking.":
			LineBreak;
			say "     Deciding to pass on swimming out to a silent offshore vessel, you keep your feet on the dry sand and continue your walk down the nearly deserted coast.";
			now Resolution of Tainted Yacht is 99; [disinterest]
	now Tainted Yacht is resolved;

Section 10 - Strange castle

Table of GameEventIDs (continued)
Object	Name
Strange Castle	"Strange castle"
Strange Castle	"Strange Castle"

Strange Castle is a situation.
ResolveFunction of Strange Castle is "[ResolveEvent Strange Castle]".
Sarea of Strange Castle is "Beach".

to say ResolveEvent Strange Castle:
	say "     Traveling along the beach, you come to an area where someone has obviously recently been hard at work. Just sitting there near the surf is an extremely intricately made sand castle, a magnificent looking edifice with numerous carefully sculpted towers and many fine details. Looking around you can't see any sign of who might have made such a thing, and then just abandoned it here. Shaking your head at the strange little building, you continue along your way, the waves behind you beginning to erode away at the small castle's structure.";
	now Strange Castle is resolved;

Section 11 - otter view

Table of GameEventIDs (continued)
Object	Name
Otter View	"otter view"
Otter View	"Otter View"

Otter View is a situation.
ResolveFunction of Otter View is "[ResolveEvent Otter View]".
Sarea of Otter View is "Beach".

when play begins:
	add Otter View to BadSpots of FurryList;

to say ResolveEvent Otter View:
	say "     As you wander along the beach, you hear some laughter and splashing from the cove up ahead. Moving forward to take a closer look, you spy a small group of otters, laughing and frolicking in the shallow water. You smile at the innocently playful creatures for a while, until their play starts to get a bit more 'hands on' with each other. At which point you continue on your journey before they notice you.";
	now Otter View is resolved;

Section 12 - Cream stand

Table of GameEventIDs (continued)
Object	Name
Cream Stand	"Cream stand"
Cream Stand	"Cream Stand"

Cream Stand is a situation.
ResolveFunction of Cream Stand is "[ResolveEvent Cream Stand]". The level of Cream Stand is 2.
Sarea of Cream Stand is "Beach".

when play begins:
	add Cream Stand to BadSpots of HermList;
	add Cream Stand to BadSpots of FurryList;

to say ResolveEvent Cream Stand:
	say "     Wandering along the beach, you notice someone seems to have recently set up one of the ice cream stands, though you don't spot anyone nearby. It is something of a hot day - perhaps you should go help yourself to some ice cream?";
	if Player consents:
		LineBreak;
		say "     Deciding to have some ice cream, you move over to the small ice cream stand, and open up the cooler packed full of vanilla ice cream. Picking up a scooper, you place a hefty scoop on one of the cones and begin to eat the white flavorful treat. The taste of the ice cream makes you wonder for a second, as it doesn't taste quite like normal vanilla ice cream does, but since the taste is absolutely delicious, you eagerly finish off the cone anyways. Thinking about getting seconds, all of a sudden you moan as your stomach churns, and your body starts to writhe and change, before you can do more than wonder just what was in that ice cream, a shadow swoops down and takes advantage of your distraction!";
		decrease HP of Player by 20;
		infect "Blue Gryphon Herm";
		challenge "Blue Gryphon Herm";
		say "     The gryphon being long gone, you shake your head as you begin to recover from the ice cream and the attack, and take a closer look at the back part of the ice cream stand while you are here. You find some small containers of gryphon milk which were obviously fed into the ice cream machine in order to bait the gryphon's little trap. Sighing at the waste, you continue on your way, though you do take a couple containers of the leftover milk, just in case it might come in handy later... or if you find another ice cream machine, that did taste pretty good after all...";
		ItemGain gryphon milk by 2;
		now Resolution of Cream Stand is 1; [got ice cream]
	else:
		LineBreak;
		say "     Being cautious by nature, you decide to forgo the tasty beach treat, and keep to your own supplies.";
		now Resolution of Cream Stand is 99; [no ice cream]
	now Cream Stand is resolved;

Section 13 - Lucky seashell

Table of GameEventIDs (continued)
Object	Name
Lucky Seashell	"Lucky seashell"
Lucky Seashell	"Lucky Seashell"

Lucky Seashell is a situation.
ResolveFunction of Lucky Seashell is "[ResolveEvent Lucky Seashell]".
Sarea of Lucky Seashell is "Beach".

to say ResolveEvent Lucky Seashell:
	say "     As you wander along the beach, you enjoy the feel of the sand underneath your feet and the beautiful sky overhead... until you nearly trip on something half buried in the sand. Cursing you look down and discover a large seashell was revealed when you nearly tripped over it, curiously you pick the shell up and marvel at the iridescent sheen of the shell. Just holding the thing makes you feel a bit better about things, who knows, maybe finding the shell means today will be a lucky day after all you think to yourself!";
	if a random number between one and five is:
		-- 1:
			say "     Finding the shell makes you scour the beach and pay much more attention to your surroundings as you continue on your walk, just in case there are any other such treasures. And while you don't actually find any more treasures on your trip down the beach, you do feel as if your eyes have become a bit sharper from the experience.";
			StatChange "Perception" by 2;
		-- 2:
			say "     Walking along the beach afterwards with a spring in your step, you scan the sands around you just in case something else useful turns up, and after just a short time, you spot a bottle of water! Wow this really must be your lucky day!";
			ItemGain water bottle by 1;
		-- 3:
			say "     Walking along the beach with the shell in hand, you can't help but play at tossing the thing up and down in your hands as you travel, enjoying the look of it as it spins in the air, and the challenge of catching it quickly and accurately. Eventually you manage to drop it into the surf, and no matter how hard you look you don't find the shining shell again. Still you resolve to pay a bit more attention to how you move your hands from now on so you don't drop anything else important, and playing with the shell already made you more aware of their positioning, so it isn't a total loss";
			StatChange "Dexterity" by 2;
		-- 4:
			say "     Traveling along with the shell, it seems like tripping over it was the least of your worries today! Your walk turns into a harrowing experience as you slip on the sand and fall several times, the wind blows sand into your face, and your feet seem to find every rock on the beach. Deciding maybe it was the shells fault after the fourth time you are nearly dragged out to sea by a sudden wave, you toss the shining pretty thing into the sea from whence it came. You feel much more ragged from the experience, though it has taught you a bit about stubbornly enduring things...";
			StatChange "Stamina" by 2;
		-- 5:
			say "     Taking the shell along with you, you find that it seems to make the day brighter as you carry it and makes you feel a bit more human just to have it with you. Eventually reaching the end of your walk, you set the shell back down on the beach so it can brighten someone else's day up like it did yours'";
			SanBoost 20;
	now Lucky Seashell is resolved;

Beach Events ends here.

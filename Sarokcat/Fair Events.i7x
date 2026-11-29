Fair Events by Sarokcat begins here.

"Adds a series of random events to Flexible Survival set in the fair area."

Section 1 - floating balloons

Table of GameEventIDs (continued)
Object	Name
Floating Balloons	"floating balloons"
Floating Balloons	"Floating Balloons"

Floating Balloons is a situation.
ResolveFunction of Floating Balloons is "[ResolveEvent Floating Balloons]".
Sarea of Floating Balloons is "Fair".

to say ResolveEvent Floating Balloons:
	say "     Wandering along the bright, sun-faded midway of the fun fair, the eerie quiet of the abandoned booths is suddenly broken by a strange, rhythmic squeaking noise overhead. Scanning the carnival stalls for the source, you finally tilt your head back and spot a cluster of colorful balloons drifting lazily on the coastal breeze above the tent tops. The sight makes you blink twice in disbelief. Hovering right in the center of the bundle is a large, glossy balloon shaped unmistakably like a naked woman - her puffed-up, buoyant limbs waving stiffly for help as she bounces softly against the others, trailing a long, curling ribbon down toward the rooftops.";
	WaitLineBreak;
	say "     [bold type]What do you want to do?[roman type][line break]";
	let Balloon_Choices be a list of text;
	add "Chase after the balloons and try to snag the dangling string." to Balloon_Choices;
	add "Stay put and watch where the strange bundle drifts." to Balloon_Choices;
	add "Ignore the weird sight and keep wandering the fair." to Balloon_Choices;
	let Balloon_Choice be what the player chooses from Balloon_Choices;
	if Balloon_Choice is:
		-- "Chase after the balloons and try to snag the dangling string.":
			LineBreak;
			say "     Breaking into a jog down the cluttered midway, you keep your eyes locked on the sky as you weave past overturned popcorn carts and ring-toss tables. The trailing ribbon dips tantalizingly close to a striped booth awning, giving you a split second of hope that you might actually catch up - right before your foot catches on a thick, coiled power cable snaking across the asphalt. You sprawl forward onto the pavement in an ungraceful heap, knocking the wind out of your lungs without taking any real hurt. Sitting up and dusting off your palms, you look back toward the sky just in time to see the floating woman clear the booths... only for a broad shadow to sweep down across the midway.";
			say "     Diving smoothly from the upper tracks of a nearby coaster, a sleek brown-and-cream hawkman intercepts the drifting cluster in midair. With a powerful sweep of his wide, spotted wings and a flash of sharp grey talons, the avian predator snatches the trailing cord effortlessly out of the sky. Tucking his broad, white-tipped tail to bank hard over the concession stands, he glides away toward the quieter rear edge of the fairgrounds, towing the frantically squeaking balloon woman bouncing along behind him like a freshly won carnival prize.";
			Balloon_Hawkman_Follow;
		-- "Stay put and watch where the strange bundle drifts.":
			LineBreak;
			say "     Deciding not to sprint blindly after floating balloons, you lean against a wooden prize booth and watch the surreal cluster drift higher above the carnival tents. Just as the buoyant, waving woman clears the roof of the nearby funhouse, a broad shadow cuts across the bright afternoon light. Dropping out of the sky from the high coaster tracks, a brown-and-cream hawkman swoops cleanly across the midway, his wide wings catching the breeze as his sharp grey talons pluck the trailing cord straight out of midair. With a triumphant, hooked-beak smirk, the feathered flyer banks hard toward the quieter rear edge of the fairgrounds, hauling the squeaking balloon woman bouncing along behind him like a giant carnival prize.";
			Balloon_Hawkman_Follow;
		-- "Ignore the weird sight and keep wandering the fair.":
			LineBreak;
			say "     Shaking your head at whatever strange nanite-warped attraction spawned a living balloon, you decide you have enough problems on the ground and keep walking down the midway without looking back.";
	now Floating Balloons is resolved;

to Balloon_Hawkman_Follow:
	WaitLineBreak;
	say "     [bold type]What do you want to do?[roman type][line break]";
	let Follow_Choices be a list of text;
	add "Follow him to see what he does with her." to Follow_Choices;
	add "Let the hawkman keep his buoyant prize and move on." to Follow_Choices;
	let Follow_Choice be what the player chooses from Follow_Choices;
	if Follow_Choice is:
		-- "Follow him to see what he does with her.":
			LineBreak;
			say "     Curious to see how this plays out, you slip quietly between a pair of striped game tents and trace the hawkman's flight path toward an isolated service courtyard behind the big top. Peeking carefully around the edge of a supply trailer, you spot the avian on top of a delivery truck's roof, putting him and his prize safely out of reach, while leaving them open to be seen from all around. His cream neck ruff is puffed and his speckled brown chest is risking with excited breaths. A bright pink, tapered shaft is already sliding eagerly out from the pale feathers between his thighs. Rather than popping or tearing under his heavy, dark grey claws, the balloon woman's glossy form proves surprisingly sturdy - squishing and squeaking softly without leaving a single scratch as he pulls her down to his lap. Far from panicking, her rounded face wears a blissed-out expression as she bounces happily against his feathered thighs, letting out eager, muffled squeaks.";
			say "     Crouched behind the trailer, you watch as the hawkman grips her buoyant waist, hoisting her up and slamming her down onto his thick, pink shaft with rapid, rhythmic strokes. He throws his hooked head back, letting out a series of triumphant, piercing screaks that echo across the empty courtyard. Beneath him, the balloon woman bounces frantically, her face locked in an ecstatic grin while she emits absurdly high-pitched, helium-warped moans and breathless pants with every thrust. As he finally hammers home and unloads his heavy load deep inside her, his load seems to shoot straight through her air-filled interior. Because her glossy form is semi-translucent, you can clearly see the pale white liquid splattering the inside of her balloon skin, painting lines and dribbles inside her as she squeaks in delighted overstimulation.";
			WaitLineBreak;
			say "     Leaving the noisy, squeaking pair to their rubbery fun, you slip quietly back out toward the main midway and continue exploring the fairgrounds.";
		-- "Let the hawkman keep his buoyant prize and move on.":
			LineBreak;
			say "     Figuring that whatever the feathered predator plans to do with a giant inflatable toy is strictly his business, you leave the sky to him and head back toward the main fairgrounds.";

Section 2 - Game crazy

Table of GameEventIDs (continued)
Object	Name
Game Crazy	"Game crazy"
Game Crazy	"Game Crazy"

Game Crazy is a situation.
ResolveFunction of Game Crazy is "[ResolveEvent Game Crazy]".
Sarea of Game Crazy is "Fair".

to say ResolveEvent Game Crazy:
	say "     As you wander through the bright, sun-faded midway of the fair, angry shouting suddenly cuts across the quiet rattle of spinning carnival banners. Past a row of shuttered food stalls, you spot a man in his twenties frantically working a classic high-striker game, sweat glistening on his brow as he slams a heavy wooden mallet onto the pad again and again. Each strike sends the metal puck racing up the tower, only for it to stop stubbornly short of the brass bell at the top. With a final, bitter curse, he hurls the mallet down onto the painted wooden counter. Glancing left and right to confirm no attendant is around, he decides to stop playing by the rules and just take what he wants.";
	say "     Leaning across the booth's counter, he wraps both hands around the biggest prize hanging on the back rack - a huge, plush dragon stitched in bright emerald green and shimmering gold - and yanks hard. Instead of sliding off its hook, his fingers sink straight into the thick synthetic stuffing as though it were warm putty. A startled shout tears from his throat, quickly pitching into frantic swearing as the stuffed toy pulls taut around his wrists. Before your eyes, the plush giant hauls him straight off his feet, dragging the kicking, thrashing thief upward into the shadowed prize rack while a faint, synthetic sheen begins blooming across his forearms.";
	WaitLineBreak;
	say "     [bold type]What do you want to do?[roman type][line break]";
	let Game_Choices be a list of text;
	add "Rush over and try to pull him free." to Game_Choices;
	add "Stand back and watch what happens to him." to Game_Choices;
	add "Leave the booth behind before whatever got him notices you." to Game_Choices;
	let Game_Choice be what the player chooses from Game_Choices;
	if Game_Choice is:
		-- "Rush over and try to pull him free.":
			LineBreak;
			say "     Sprinting across the midway, you vault toward the booth and lunge to grab the trapped man by his belt and ankles. By the time your fingers close around his kicking boots, however, it is already far too late to haul him down. Beneath your palms, his jeans and sneakers suddenly melt away, his body shrinking and lengthening in bizarre harmony as a wave of plush emerald fur and metallic gold fabric sweeps rapidly down his legs. Your hands lose all purchase on the soft, stuffed material, dropping you back a step onto the gravel as his frantic cries cut off into dead silence.";
			say "     Catching your breath beside the counter, you stare up at the prize hooks where the thief had been dangling seconds ago. Hanging cleanly side-by-side are now two identical, oversized green-and-gold stuffed dragons, swaying gently in the coastal breeze. As your gaze lingers on their shiny glass eyes, you could swear one of them slowly winks at you before freezing completely still. Shaking your head, you back cautiously away from the booth, deciding it is best not to touch anything you didn't win fairly in this crazy place.";
		-- "Stand back and watch what happens to him.":
			LineBreak;
			say "     Keeping a safe distance beside a nearby popcorn cart, you fold your arms and watch the spectacle play out without risking your own skin. Suspended off the ground by his trapped wrists, the man screams and curses wildly as the booth drags him closer to the prize hooks. His limbs simultaneously stretch and compress right in front of your eyes, human flesh vanishing beneath a swift tide of plush green fur and shimmering gold fabric until his thrashing abruptly stops. Now, two oversized green-and-gold stuffed dragons hang peacefully side-by-side from the rack. As you stare at their glassy eyes, you could almost swear one gives you a wink before going completely rigid. Shaking your head, you turn away, making a quiet note never to steal from a carnival booth in this place.";
		-- "Leave the booth behind before whatever got him notices you.":
			LineBreak;
			say "     Deciding you have zero interest in sticking around to find out what kind of cursed carnival trick is eating the guy, you immediately turn on your heel and walk briskly away. Behind you, the muffled shouting and thrashing rapidly give way to an abrupt, eerie silence, though you don't bother looking back over your shoulder. By the time you round the corner past a faded funhouse tent, you figure whatever happened at that booth is a harsh reminder to keep your hands to yourself around the fairgrounds.";
	now Game Crazy is resolved;

Section 3 - fair food cart

Table of GameEventIDs (continued)
Object	Name
Fair Food Cart	"fair food cart"
Fair Food Cart	"Fair Food Cart"

Fair Food Cart is a scavevent.
ResolveFunction of Fair Food Cart is "[ResolveEvent Fair Food Cart]".
Sarea of Fair Food Cart is "Fair".

to say ResolveEvent Fair Food Cart:
	say "     As you stroll down the sun-faded midway of the fun fair, an unexpectedly delicious scent cuts straight through the coastal air - warm melted butter, sea salt, and freshly popped corn. Following the aroma past a row of shuttered game booths, you find a brightly striped carnival food cart parked beside the main walkway. Unlike the darkened stalls surrounding it, this cart still has power; a quiet battery unit hums beneath the counter, keeping the yellow heat lamps inside the glass popcorn case glowing warm and bright. Right on the stainless-steel serving ledge sits a large, striped paper bucket piled high with fluffy golden kernels, looking completely fresh and set out ready for pickup.";
	say "     Before reaching out for an easy meal, you pause and scan the surrounding fairgrounds. Nobody is standing behind the cart's serving window, even though the metal scoop still rests inside the glass hopper and the heat lamps haven't begun to scorch the leftover corn. Just as unsettling, there is no sign of the customer who clearly ordered the bucket; a crumpled bill rests tucked under a butter dispenser beside a half-empty soda cup, yet the paved midway stretches out completely empty in both directions. There are no overturned chairs, no spilled kernels, and no suspicious fluids splattered on the ground - both vendor and buyer simply vanished mid-transaction. Your stomach gives a hungry rumble at the rich buttery smell, leaving you to weigh an easy snack against the nagging worry that nothing in this weird carnival comes without a catch.";
	WaitLineBreak;
	say "     [bold type]What do you want to do?[roman type][line break]";
	let FoodCart_Choices be a list of text;
	add "Taste a kernel and take the bucket of popcorn with you." to FoodCart_Choices;
	add "Leave the eerie food cart alone and keep walking." to FoodCart_Choices;
	let FoodCart_Choice be what the player chooses from FoodCart_Choices;
	if FoodCart_Choice is:
		-- "Taste a kernel and take the bucket of popcorn with you.":
			LineBreak;
			say "     Stepping up to the counter after a final sweep of the nearby booths, you figure a quick test won't hurt. You pluck a single warm, golden kernel from the top of the striped bucket and pop it into your mouth, standing dead still as you brace for any bitter chemical tang, creeping warmth, or sudden shift in your body. Instead, all you get is crisp corn, rich butter, and sea salt - shockingly normal fair food without a single strange aftertaste. A full minute passes without so much as a tingle of nanite trouble, easing the knot in your shoulders. Deciding not to pass up an honest meal in a place like this, you eat a few more handfuls while packing the rest safely away in your bag before heading down the midway.";
			ItemGain food by 1;
		-- "Leave the eerie food cart alone and keep walking.":
			LineBreak;
			say "     As mouth-watering as the buttered popcorn smells, a humming food cart with both vendor and customer mysteriously missing feels way too much like bait waiting for a careless scavenger. In a city overrun by nanite traps and bizarre transformations, unattended free snacks sitting neatly on a counter set off every survival instinct you have. Pulling your hand back before touching the stainless steel, you swallow down your hunger, leave the mysterious bucket sitting untouched on the counter, and move on down the midway.";
	now Fair Food Cart is resolved;

Section 4 - Happy silly feeling

Table of GameEventIDs (continued)
Object	Name
Happy Silly Feeling	"Happy silly feeling"
Happy Silly Feeling	"Happy Silly Feeling"

Happy Silly Feeling is a situation.
ResolveFunction of Happy Silly Feeling is "[ResolveEvent Happy Silly Feeling]".
Sarea of Happy Silly Feeling is "Fair".

to say ResolveEvent Happy Silly Feeling:
	say "     As you wander through the sun-faded midway of the fun fair, loud, rhythmic squeaking echoes from an open plaza between two game tents. Peeking cautiously around the edge of a ticket booth, you spot three living latex creatures locked in an absurd, noisy altercation. A bright orange-and-white latex fox ducks and weaves while letting out frantic, high-pitched squeaks, clearly dodging a sleek black latex cat who is swinging wild, rubbery slaps at his snout. Seconds later, a massive, glossy-striped latex tiger steps between them, grabs both smaller beasts by the scruffs, and starts knocking their skulls together indiscriminately - their rubbery faces squishing flat against each other with loud, comedic thumps.";
	say "     You freeze behind the booth, muscles tensing at the thought of catching the attention of three infected beasts at once, especially a tiger that size. Hearing your feet shift on the gravel, all three creatures halt mid-scuffle and snap their glossy heads straight toward your hiding spot. For a tense second, the plaza goes completely silent. Then the fox lets out a defiant little chirp, the cat swats him across the ear with a sharp rubbery snap, and the entire trio immediately goes right back to shoving and gesturing wildly at one another, deciding their petty argument matters far more than a bystander.";
	WaitLineBreak;
	say "     [bold type]What do you want to do?[roman type][line break]";
	let Silly_Choices be a list of text;
	add "Relax and watch the ridiculous slapstick play out." to Silly_Choices;
	add "Keep your guard up and hurry away while they're distracted." to Silly_Choices;
	let Silly_Choice be what the player chooses from Silly_Choices;
	if Silly_Choice is:
		-- "Relax and watch the ridiculous slapstick play out.":
			LineBreak;
			say "     Dropping your guard a bit, you lean against the wooden booth and watch the ridiculous spectacle unfold. Without any immediate danger, the sheer absurdity of the Three Stooges routine finally hits you, and a genuine chuckle escapes your throat as the fox yelps and ducks another sweeping paw. Matters escalate into pure slapstick when the flustered cat grabs a leftover pie off a nearby snack cart and smears it straight across the tiger's glossy muzzle. Within seconds, carnival snacks and sticky filling are flying everywhere in a squeaking storm of rubber limbs and muffled snarls. Laughing openly now, you slip back around the corner before any stray pastry comes sailing your way, carrying a wide, lingering grin down the midway, your head feeling remarkably clear.";
			SanBoost 25;
		-- "Keep your guard up and hurry away while they're distracted.":
			LineBreak;
			say "     You don't find three unpredictable, nanite-warped predators squabbling in the open remotely funny - if anything, the frantic squeaking and wild swinging only make your skin crawl. Even if they are ignoring you for the moment, there is no telling when that massive latex tiger might get bored with his companions and decide to chase something new. Keeping low behind the line of striped booths, you back quietly away down a side walkway and hurry toward the far end of the midway, glancing over your shoulder until the obnoxious squeaks finally fade behind you.";
	now Happy Silly Feeling is resolved;

Section 5 - Flashing fair lights

Table of GameEventIDs (continued)
Object	Name
Flashing Fair Lights	"Flashing fair lights"
Flashing Fair Lights	"Flashing Fair Lights"

Flashing Fair Lights is a situation.
ResolveFunction of Flashing Fair Lights is "[ResolveEvent Flashing Fair Lights]".
Sarea of Flashing Fair Lights is "Fair".

to say ResolveEvent Flashing Fair Lights:
	say "     As you walk along a quiet stretch of the fair's midway, a brilliant flash of light catches your eye from beneath a dark, enclosed booth canopy. Inside the shadowed alcove, a tall ring of carnival bulbs pulses in a crisp, swirling loop of crimson, cobalt, and bright gold, paired with an upbeat mechanical tune humming from hidden speakers. Mounted on the ledge in front of the display sits a single shiny button beneath a cheerful painted sign: 'Press the button when the gold light shines and win a free prize!' Even from several paces back, the spinning pattern has a strangely catchy rhythm that tugs at your attention, inviting you to step into the shade and watch for the gold.";
	WaitLineBreak;
	say "     [bold type]What do you want to do?[roman type][line break]";
	let Lights_Choices be a list of text;
	add "Step up to the button and watch the lights to win a prize." to Lights_Choices;
	add "Look away immediately and walk past the glowing booth." to Lights_Choices;
	let Lights_Choice be what the player chooses from Lights_Choices;
	if Lights_Choice is:
		-- "Step up to the button and watch the lights to win a prize.":
			LineBreak;
			say "     Curious enough to try your luck, you step under the dark canopy, hover a hand over the shiny button, and fix your gaze on the swirling bulbs. As the ring of crimson, cobalt, and gold spins faster and faster, you track the bright gold light around the loop and slap your palm down onto the switch.";
			let bonus be (( Dexterity of Player minus 10 ) divided by 2);
			let diceroll be a random number from 1 to 20;
			say "You roll 1d20([diceroll])+[bonus] = [special-style-1][diceroll + bonus][roman type] vs [special-style-2]12[roman type] (Dexterity Check):[line break]";
			if diceroll + bonus >= 12:
				say "     Your timing is only a hair slow - the chasing light halts abruptly on the bright cobalt bulb sitting right beside the gold. A cheerful little chime rings out from the speakers, and a small chute below the counter clatters open, sliding out a wrapped chocolate bar as a consolation prize. Looking at that near-miss, you feel a nagging urge to stick around and try just one more time.";
				ItemGain food by 1;
			else:
				say "     Your timing misses the mark entirely, halting the chasing light on a dull crimson bulb well away from the gold. The hidden speakers let out a mocking, descending 'duh, duh, duuuh' trombone sound while the prize chute stays stubbornly shut. Frustrated at missing such an easy shot, you feel a sudden itch to wait for another round and finally win.";
			say "     You decide to watch for the gold light to swing back into an easier rhythm, keeping your eyes glued to the mesmerizing ring. One spin blurs smoothly into the next as the tinny carnival melody loops inside your skull, syncing up with the rhythmic flicker until your hand simply stays hovering above the button. Minutes slip by without you realizing it, your mind drifting deeper into a warm, syrupy daze. Vivid daydreams bloom behind your eyes - pictures of you staying in the fair forever, cheerfully running one of the booths, or dangling peacefully as a furry plushie prize waiting for some lucky winner. Realizing with a jolt that you have been staring blankly at the flashing bulbs for far too long, you force yourself to wrench your gaze away and stagger back into the open air before you succumb any deeper. It takes a dizzy moment to remember who you are, and even as you remind yourself how dangerous this place is, a stubborn whisper in the back of your head insists staying could be fun...";
			SanLoss 25;
		-- "Look away immediately and walk past the glowing booth.":
			LineBreak;
			say "     Knowing better than to stare straight into an obvious trap, you immediately wrench your gaze away from the swirling bulbs and focus on the gravel at your feet. Whatever nanite trickery is powering a 'free prize' machine in an empty carnival is nothing you want any part of. Keeping your eyes angled firmly away from the dark canopy, you pick up your pace and leave the glowing booth and its creepy little tune fading behind you, your head completely clear.";
	now Flashing Fair Lights is resolved;

Section 6 - Salty taffy

Table of GameEventIDs (continued)
Object	Name
Salty Taffy	"Salty taffy"
Salty Taffy	"Salty Taffy"

Salty Taffy is a scavevent.
ResolveFunction of Salty Taffy is "[ResolveEvent Salty Taffy]".
Sarea of Salty Taffy is "Fair".

to say ResolveEvent Salty Taffy:
	say "     Wandering through the cheerful midway of the fair, you come across a stand selling old fashioned salt water taffy, the fresh sticky stuff set up on the counter with a sign next to them saying 'free samples'. Deciding to take a chance, you help yourself to one of the pieces of sticky candy. Chewing it as you go on your way, you find the salty and sweet treat to be a wonderful accompaniment to the fair itself. Unfortunately, though, the sticky stuff gums up your mouth and dries it out as you chew, and the salty part of the taste seems to make you even thirstier than before.";
	PlayerEat 6;
	say "[line break][bold type]Your thirst has increased by 20![roman type][line break]";
	increase thirst of Player by 20;
	now Salty Taffy is resolved;

Section 7 - Prize winning toss

Table of GameEventIDs (continued)
Object	Name
Prize Winning Toss	"Prize winning toss"
Prize Winning Toss	"Prize Winning Toss"

Prize Winning Toss is a situation.
ResolveFunction of Prize Winning Toss is "[ResolveEvent Prize Winning Toss]".
Sarea of Prize Winning Toss is "Fair".

to say ResolveEvent Prize Winning Toss:
	say "     Wandering through the games area of the midway, staring at the shining and sparkling fair games, you eventually give in to temptation and try one of the tossing games, only to be surprised to find it is surprisingly hard, giving up you toss your last ring halfheartedly at the target and turn to leave, only to have to booth light up behind you. Looking backwards you see your last toss actually managed to make it onto the moving prize ring, and you actually won one of the lower tier prizes. Smiling at your lucky toss, you snag a pack of soda from the prize stack, and continue along your way, whistling along with the fair music.";
	ItemGain soda by 4;
	now Prize Winning Toss is resolved;

Section 8 - Sudden stampede

Table of GameEventIDs (continued)
Object	Name
Sudden Stampede	"Sudden stampede"
Sudden Stampede	"Sudden Stampede"

Sudden Stampede is a situation.
ResolveFunction of Sudden Stampede is "[ResolveEvent Sudden Stampede]".
Sarea of Sudden Stampede is "Fair".

to say ResolveEvent Sudden Stampede:
	say "     Wandering through the cheerful midway of the fair, you think you hear someone scream for a minute. Turning to look, you see someone run by down the other lane arms waving in the air as they obviously panic. Blinking you are about to call out, when you hear a rumbling noise over the carnival music, your mouth open you have no choice but to stare as a large stampede of plush prize animals follows after the screaming individual, everything from plush lions hunting, to giant teddy bears, and even some furry large snakes go charging down the lane, so intent on their target none of the seem to notice you. Closing your mouth with a snap, you definitely decide there isn't anything you can do to help someone that much in demand, you move along down the midway before they can circle back around..";
	now Sudden Stampede is resolved;

Section 9 - Strange barker

Table of GameEventIDs (continued)
Object	Name
Strange Barker	"Strange barker"
Strange Barker	"Strange Barker"

Strange Barker is a situation.
ResolveFunction of Strange Barker is "[ResolveEvent Strange Barker]".
Sarea of Strange Barker is "Fair".

to say ResolveEvent Strange Barker:
	say "     Wandering through the cheerful midway of the fair, you hear someone shouting out something, and move over to take a look, surprisingly you find a man covered in clown makeup standing in front of a ride shouting out its endorsements, in an attempt to tempt the nonexistent crowd inside, moving closer you try to talk to the man, only to be shouted at directly by the carnival barker. Regardless of what you do, his spiel doesn't seem to change any, and moving closer, you note that his feet seem to have become attached to the barkers stand, anchoring him there as he repeats his speech over and over again. Shuddering slightly at the strangeness of it all, you definitely decide not to try that ride.";
	now Strange Barker is resolved;

Section 11 - Ferris fun time

Table of GameEventIDs (continued)
Object	Name
Ferris Fun Time	"Ferris fun time"
Ferris Fun Time	"Ferris Fun Time"

Ferris Fun Time is a situation.
ResolveFunction of Ferris Fun Time is "[ResolveEvent Ferris Fun Time]".
Sarea of Ferris Fun Time is "Fair".

to say ResolveEvent Ferris Fun Time:
	say "     Wandering through the cheerful midway of the fair, you quickly find yourself in trouble as a number of the beasts that inhabit the fair seem to have found you. Realizing there are far too many for you to easily fight, you quickly flee down the shining and sparkling midway, while they give hot pursuit. Eventually taking a chance, you duck into one of the Ferris wheel cages, and slam the door shut, hoping they won't find you. To your surprise the wheel starts up again right away, swinging you up and away from your pursuers, and giving you a great view of the fair itself, as you go higher you can see the entire ruined skyscape of the city spread out before you, and the ominous smoke rising from near the capital building. Still swinging around in the air as the wheel spins is actually kind of fun, and you find yourself smiling as the ride stops, even better your pursuers are long gone, so you continue off into the fairgrounds while whistling a little tune.";
	SanBoost 10;
	now Ferris Fun Time is resolved;

Section 12 - Rubber tiger chase

Table of GameEventIDs (continued)
Object	Name
Rubber Tigerchase	"Rubber tigerchase"
Rubber Tigerchase	"Rubber Tigerchase"

Rubber Tigerchase is a situation.
ResolveFunction of Rubber Tigerchase is "[ResolveEvent Rubber Tigerchase]". The level of Rubber Tigerchase is 6.
Sarea of Rubber Tigerchase is "Fair".

when play begins:
	add Rubber Tigerchase to BadSpots of FemaleList;
	add Rubber Tigerchase to BadSpots of FurryList;

to say ResolveEvent Rubber Tigerchase:
	say "     Wandering through the cheerful midway of the fair, you spot one of those rubber tigresses hanging around doing something at one of the prize booths, unfortunately it seems to spot you at the same time. Somewhat unusually for one of the rubber beasts, it squeaks and flees down towards one of the nearby buildings, do you give chase?";
	if Player consents:
		LineBreak;
		say "     Chasing the rubber tigress down the narrow paths between booths, you follow the flickering glimpses of that black and orange tail until you lose sight of it behind one of the employee buildings, you are about to turn away when you notice one of the doors leading into the building is slightly ajar. Smiling at the discovery, you quickly barge into the building ready to fight, only to find yourself drenched in some kind of sticky stuff. Trying to claw the stuff out of your eyes as it coats you, you realize you fell for one of the oldest tricks in the book, and are now covered in some kind of orange and black tinted paint that someone balanced above the door you barged through. You groan as you can feel the stuff sinking into your skin and changing you, and then your eyes go wide as the tigress you were chasing appears before you with a grin and attacks!";
		infect "Rubber Tigress";
		decrease HP of Player by 10;
		challenge "Rubber Tigress";
		say "     The rough encounter over, you drag yourself away, still spitting out tiger-striped paint and feeling rather strange due to being coated in the stuff. You resolve to be more careful in the future.";
		now Rubber Tigerchase is resolved;
	else:
		LineBreak;
		say "     Deciding not to push your luck, you move on down the midway, leaving the tigress to chase her own tail.";

Section 13 - Lion modifying

Table of GameEventIDs (continued)
Object	Name
Lion Modifying	"Lion Modifying"

Lion Modifying is a situation.
ResolveFunction of Lion Modifying is "[ResolveEvent Lion Modifying]".
Sarea of Lion Modifying is "Fair".
[ Quest requires all three ]
when play begins:
	add Lion Modifying to BadSpots of MaleList;
	add Lion Modifying to BadSpots of FemaleList;
	add Lion Modifying to BadSpots of FurryList;

to say ResolveEvent Lion Modifying:
	if borisquest is 0:
		say "     Wandering through the cheerful midway of the fair, you hear a strange tearing noise from behind one of the maintenance sheds. Curiosity getting the best of you, you cautiously take a look behind the shed. Glancing behind the shed, you are surprised to notice one of those plush lion beasts wandering the fair, this one seems to have been tearing at a box of some sort marked 'joke gifts' letting several small pink things wrapped in plastic spill out. As you watch in surprise, the lion rips and tears at the plastic, seeming to have trouble with his soft plush claws and stuffed teeth, finally though it manages to work the package open, and the pink item inside spills out. You have a momentary glimpse of the item as it rolls into view, and are surprised to note it seems to be a rubbery bit of plastic stretched over a cock-shaped bit of packing, then your view of the item is temporarily obscured again as the lion pounces on the bit of rubber eagerly. With its ass up in the air as it pounces, you notice that unlike most of the lions in the fair, this one still seems to be completely neuter, which makes you wonder what it needs the fake cock for.";
		say "     Your curiosity is soon answered as the lion clumsily manipulates the fake rubbery thing down to where its own cock should be, giving you a better view of the 'joke' gift, and the lions ass at the same time. You think the rubbery item is some form of condom material shipped for display on a fake cock... but whatever it is, the lion seems intent on settling the base up against where its cock should be, and then pressing it inwards. The beast roars in what seems to be pain, causing you to blink for a second, then you note the rubbery fake cock seems to be changing slightly, becoming slightly pointed, and sinking into the lion, the displaced stuffing and fabric bulging out to form a pair of balls and a sheath for what looks more and more like a regular cat's cock! You are shocked to see what is basically just a shape and some stuffing slowly converting into nearly living material as the plush lion continues to shove it into itself roughly, yowling in and growling as it does so. Then again you remind yourself that the plush creature itself was little more than fabric and stuffing at one point most likely, and it seems to be moving around and is pretty much alive itself. The creature continues to roll around the area, its paws touching its new acquisition, and soon it starts rubbing its new cock on anything in sight, at this point you decide it would be best to get out of there while you can, before it tries rubbing its new cock on you... Wandering away down the midway again, you have a strange thought and wonder if [if boristalk > 0]Boris[else]that lion mascot[end if] might be interested in hearing about your strange encounter with the lion.";
		now borisquest is 1;
	else if boristalk is 2:
		say "     Hunting through the fair again, you find the maintenance shed where you spotted the lion modifying itself, and recalling Boris's request, you carefully go around back to see if you can find something similar for him. Looking at the area, it seems to be deserted, though there is obviously sticky residue from where a number of plush beasts appear to have 'celebrated' their new additions. Moving over to the torn open box, you note the large amount of empty packets scattered around. Picking one up it reads, 'King Kongdoms, they feel so real it's almost like your own cock!' Sighing you have to admit under the circumstances the condoms do seem to be pretty real indeed. Doing a quick search of the area before any of the creatures can return, you find plenty of empty packages, but none of the actual product left, looking through the other boxes back here doesn't turn up anything of use either. Sighing you slump your shoulders in defeat, it looks like you will be returning to Boris empty handed this time.";
		increase borisquest by 1;
		now Resolution of Lion Modifying is 1; [info for modding Boris]
		now Lion Modifying is resolved;
	else:
		say "     Passing by the area where you saw the lion modifying itself, you shudder for a minute as you recall the strange sight, although for some reason thinking of lion cocks reminds you of Boris, who is unfortunately missing his.";

Instead of conversing the Lisa while borisquest is 3:
	say "     'You're looking for a what?' Lisa says in surprise, 'Um I don't think we have that brand of condom right now, would another brand suffice?'";
	say "     You explain that you aren't sure if another brand would work the same way, since you aren't sure why or how this brand seems to work to begin with. 'That's a strange comment,' Lisa says, the mousetaur obviously puzzled. 'Work for what? No look why don't you explain exactly what you need to happen, and I'll see what I can do to help.'";
	say "     You take time to explain Boris the lions predicament, and when she stops laughing you explain what you saw with the plush lions and the changes that you and Boris hope can be duplicated for him as well. 'That poor... well lion,' Lisa says, still snickering slightly at the situation, 'Well now that I know what the problem is, how could I not try to help out?' Lisa asks you rhetorically, as she moves her long mouselike form out from behind the counter and starts searching through the back of the store. 'I think I might have something here even better than what you were thinking about using, if it is still here anyways... Ah here we go!' she exclaims triumphantly, a large grin crossing her face as she returns carrying something rather large and pointed. As she sets it down on the counter, you get a closer look at the item, and find yourself grinning in amusement as well.";
	say "     Looking at the item Lisa set out on the counter, you are amused to find it appears to be a rather large novelty dildo, made of some kind of red substance. The dildo is both slightly pointed and barbed, and in all ways other than its sheer size appears to resemble the cock of a cat. Wondering who would purchase such a thing, you send Lisa a questioning glance. The mousetaur shrugs, seeming to have anticipated your reaction, 'You would be surprised at the kind of stuff some people buy here, to be honest you are just lucky we still had that one around, that and the canine variety were hard to keep on the shelves,' Lisa says, causing you both to chuckle slightly as you stare at the barbed dildo. Shaking your head sadly, you start to ask her how much this is going to cost, but she waves her paw and cuts you off before you can finish asking. 'Just take it, it's the least I can do to help this poor lion friend of yours out,' she says with a buck toothed grin at the situation. 'Besides,' she continues, 'it isn't like accounting for all the stock is going to be a major priority for me anytime soon. If the store owner is even around afterwards, he can bitch at me about it then, possibly literally if he ran into one of those German shepherds out there,' she says with a smile as she hands you the feline dildo. 'Better you find a use for it with your friend out there. Hopefully it will work as well or better than those condos. If it doesn't, though, come on back and see me and we will find something else for the poor lion, and if it does work... well, you and the lion can come on back and see me and maybe we can stress test it for him,' Lisa says with a smile and a wink.";
	now borisquest is 4;

Section 14 - Locked lockers

Table of GameEventIDs (continued)
Object	Name
Locked Lockers	"Locked Lockers"

Locked Lockers is a situation.
ResolveFunction of Locked Lockers is "[ResolveEvent Locked Lockers]". The level of Locked Lockers is 6.
Sarea of Locked lockers is "Fair".

[ Quest requires all three ]
when play begins:
	add Locked Lockers to BadSpots of MaleList;
	add Locked Lockers to BadSpots of FemaleList;
	add Locked Lockers to BadSpots of FurryList;

to say ResolveEvent Locked Lockers:
	if Christyquest is 0:
		say "     Traveling through the fair, you note a sign up on a half hidden door. The sign says 'Employee lockerups, authoritised personnel only.' Grinning a little at the amusing misspelling, you wander over and try the door, figuring if there is anything of use to be found, it might be in an employee locker room. Unfortunately the door is locked, and you can't seem to find any other way into the area. Sighing, you move back off into the fairgrounds.";
	else:
		say "     Traveling through the fair, you note a sign up on a half hidden door. The sign says 'Employee lockerups, authoritised personnel only.' Grinning a little at the amusing misspelling, you wander over and try the door, figuring if there is anything of use to be found, it might be in an employee locker room. Unfortunately the door is locked, causing you to sigh and turn to leave, only to remember the key Boris gave you earlier! Turning back to the door, you try out the key, and success! The door opens into a rather nice, well-lit locker room, though the room appears to be in a bit of disarray, since it looks like several people tried to make a stand in here. Indeed as you move inside the room you find some of them are still here! Or what is they have become anyways!";
		challenge "Rubber Tigress";
		challenge "Rubber Tigress";
		say "     Recovering from the unexpected assault, you take another look around the room, from the looks of the room and the smell of sex in the air, somehow you doubt those were all the participants in whatever happened here, making you eye the two other doors leading out of the room with some trepidation. Deciding it might be best just to be about your business as quickly as possible, you search the room for the box Boris asked you for. You find several strange items, and even a couple of cans of soda someone had stuck in their locker, but are about to give up on the package, when you notice a rather unwieldy box stuck back on top of some of the lockers. Hauling the box down, you note it has the letters 'Christy' scrawled on the top in black marker, you wonder what this Christy could have had that Boris thinks will be so helpful. Sadly the box is tied up tight with several bits of twine, and you don't want to annoy Boris if he needs the box unopened, you decide just to take it back to him to find out. Besides, you think as you hurry out of the room, you thought you heard something coming from one of the other doors.";
		ItemGain soda by 2;
		now Christyquest is 2;
		now Resolution of Locked lockers is 1;
		now Locked lockers is resolved;

Fair Events ends here.

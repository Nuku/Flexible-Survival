Version 1 of TruckerGang by Wahn begins here.
[Version 1 - New Location]

Section 1 - Location

Table of GameRoomIDs (continued)
Object	Name
Grimy Alley	"Grimy Alley"

Grimy Alley is a room.
Description of Grimy Alley is "[GrimyAlley_Desc]".
The scent of Grimy Alley is "[GrimyAlley_Scent]".

to connect_TruckerGangAlley:
	let targetroom be Entrance To The High Rise District;
	change the northwest exit of targetroom to Grimy Alley;
	change the southeast exit of Grimy Alley to targetroom;

to say GrimyAlley_Desc:
	say "     You're standing in a narrow, dark alley between some old brick stores. Judging by the dirt, loose bricks, and mixed construction rubble and machines piled up here, it's been this way ever since before the nanite apocalypse kicked off. A construction scaffold is erected in the gap between the buildings left and right, with lighter bricks visible in a large patch - repaired before things went to hell. The street-front of the scaffold has a tarp tied to it across all two stories of its height, hiding the alley effectively from street view. Without instructions, you doubt you'd ever have found the place.";

to say GrimyAlley_Scent:
	say "     Drawing in a deep breath, you smell a questionable bouquet of cement dust and some only moderately aromatic forgotten garbage. No trace of cum in the air in here. Seems the out-of-the-way corner isn't frequented by the roaming ferals at all.";

Table of GameRoomIDs (continued)
Object	Name
Trucker Gang's Alley	"Trucker Gang's Alley"

Trucker Gang's Alley is a room.
Description of Trucker Gang's Alley is "[TruckerGangAlley_Desc]".
The scent of Trucker Gang's Alley is "[TruckerGangAlley_Scent]".
Trucker Gang's Alley is north of Grimy Alley.

to say TruckerGangAlley_Desc:
	say "     The alley you're standing in is a little more than a single lane wide, and surrounded by three-story brick buildings, making it fairly dark even in the light of day. The main thing dominating it is a transport truck, which blocks the way north completely. You can't help but wonder how the person that drove it there got out - there for sure isn't room to open the doors, it being so tight between the buildings. Not that anyone seems interested in moving the truck anywhere - its back is open, and you can see goods piled up to the roof inside. A treasure trove for a looter in the nanite apocalypse, were it not for the half a dozen or so Trucker Gang members lounging against walls, sorting through stuff in the open truck, or carrying items in and out of the back doors of a building.";

to say TruckerGangAlley_Scent:
	say "     This being the territory of a gang of mixed infected, the aroma of the alley is free of trash and garbage smells. You catch hints of cigarette smoke and the scent of cum - not overwhelmingly so, though.";

Section 2 - NPC

Table of GameCharacterIDs (continued)
object	name
Trucker Gang Members	"Trucker Gang Members"

Trucker Gang Members is a man.
Trucker Gang Members is in Trucker Gang's Alley.
understand "Jerry" as Trucker Gang Members.
ScaleValue of Trucker Gang Members is 3. [human sized]
SleepRhythm of Trucker Gang Members is 0. [0 - awake at all times, 1 - day active, 2 - night active]
OralVirgin of Trucker Gang Members is false.
Virgin of Trucker Gang Members is false.
AnalVirgin of Trucker Gang Members is false.
PenileVirgin of Trucker Gang Members is false.
SexuallyExperienced of Trucker Gang Members is true.
Sterile of Trucker Gang Members is true. [steriles can't knock people up]
MainInfection of Trucker Gang Members is "".
Description of Trucker Gang Members is "     A number of Trucker Gang members are lounging around the alley, just leaning against walls or sitting on boxes and smoking, or going about some business inside the truck or an adjoining building, whose back door is propped open. You can feel several pairs of eyes on you at all times, following you with hungry and predatory attention. One buff and muscular guy near the front seems ready to talk to you - he's even mostly human, aside from a somewhat stretched-looking lower face, prominent canine teeth flashing in the light when he opens his blunt muzzle, and the fact that his legs end in digitigrade wolf paws. 'Sup? Wanna trade?' he asks, looking you up and down.".
[Conversation of Trucker Gang Members is { "Yap!" }.]
Scent of Trucker Gang Members is "     You catch hints of cigarette smoke and the scent of cum - not overwhelmingly so, though.".

instead of conversing Trucker Gang Members:
	say "     [bold type]What exactly do you want to say to them?[roman type][line break]";
	let Trucker_Gang_Choices be a list of text;
	if "TruckerGangIntroduced" is not listed in traits of Trucker Gang Members:
		add "Introduce yourself and learn who they are." to Trucker_Gang_Choices;
	else:
		add "Greet Jerry and ask what's new around these parts." to Trucker_Gang_Choices;
		add "Ask for a reminder of the trade terms." to Trucker_Gang_Choices;
		if carried of food > 0:
			add "Trade some food for beer." to Trucker_Gang_Choices;
		if carried of food > 4:
			add "Trade a bunch of food (5) for a six-pack." to Trucker_Gang_Choices;
		if carried of chips > 0:
			add "Trade some chips for beer." to Trucker_Gang_Choices;
		if carried of chips > 4:
			add "Trade a bunch of chips (5) for a six-pack." to Trucker_Gang_Choices;
	add "Tell the speaker nevermind and step back from the gang members." to Trucker_Gang_Choices;
	let Trucker_Gang_Choice be what the player chooses from Trucker_Gang_Choices;
	if Trucker_Gang_Choice is:
		-- "Introduce yourself and learn who they are.":
			LineBreak;
			TruckerGangIntro;
		-- "Greet Jerry and ask what's new around these parts.":
			LineBreak;
			TruckerGangNews;
		-- "Ask for a reminder of the trade terms.":
			LineBreak;
			say "     Jerry lets out a sharp snort and rolls his eyes, gesturing toward the open cargo bay of the truck with a blunt-clawed hand. 'Seriously? You got sex on the brain or something, buddy? How'd you forget already - it ain't that hard to remember!' Shaking his head with an amused smirk, the wolf-hybrid ticks the rules off on his fingers one by one: one decent, properly sealed food item - either regular rations or a fresh bag of chips, none of that sketchy half-eaten crap - gets you one capped bottle of beer. 'And since we're feeling real generous out here in the wasteland, five sealed pieces gets you a whole six-pack. Keep it clean, bring good grub, and we're golden. Got it memorized this time?'";
		-- "Trade some food for beer.":
			LineBreak;
			say "     Pulling a sealed food item from your pack, you hold it out to Jerry. He takes it in one broad hand, brings the package up to his stretched, blunt muzzle, and gives it a loud, thorough sniff to make sure it hasn't gone bad. Satisfied with a sharp nod, he twists around and tosses it casually over his shoulder to one of the gang members lounging by the propped-open back door, who snatches it out of the air with a grunt of thanks. Turning back, Jerry reaches into a crate inside the truck and hands you a capped bottle of beer with an easy smirk.";
			ItemLoss food by 1;
			ItemGain TodtGrains Beer by 1;
		-- "Trade a bunch of food (5) for a six-pack.":
			LineBreak;
			say "     Digging five sealed food items out of your bag, you stack them into Jerry's waiting hands. The muscular hybrid raises an eyebrow, bringing the top package up to his stretched muzzle for a quick, scrutinizing sniff before approving the lot with a satisfied grunt. 'Alright, that'll do,' he mutters, tossing the bundle across the alley to a pair of guys sorting supplies near the building's back door. Reaching into the dark interior of the transport truck, he pulls out a full cardboard six-pack of capped beer bottles and thrusts it into your arms, flashing a toothy grin. 'Pleasure doing business with ya.'";
			ItemLoss food by 5;
			ItemGain TodtGrains Beer by 6;
		-- "Trade some chips for beer.":
			LineBreak;
			say "     Fishing out a sealed bag of chips, you pass it over to Jerry. The buff canine squeezes the bag lightly to check that the air seal is still intact, then holds it under his blunt nose for a quick sniff before letting out a pleased snort. Without hesitation, he chucks the bag sideways to one of his crewmates leaning against the brick wall, who catches it one-handed and pops it open right away. Reaching behind himself into the open cargo bed, Jerry grabs a single capped bottle of beer and presses it into your palm with a casual nod. 'There ya go. Enjoy.'";
			ItemLoss chips by 1;
			ItemGain TodtGrains Beer by 1;
		-- "Trade a bunch of chips (5) for a six-pack.":
			LineBreak;
			say "     Hauling out five intact bags of chips from your gear, you hand the bulky armful over to Jerry. He checks the seals with blunt fingers and takes a quick sniff near his canine nose, giving an approving nod once he confirms they're all fresh. 'Nice haul,' he chuckles, tossing the crinkling bags to a couple of gang members sitting on crates by the back door, who immediately start divvying them up. Jerry pivots toward the truck, hauls out a full six-pack of capped beer bottles, and hands it over with a sharp grin. 'Don't drink it all in one spot, buddy.'";
			ItemLoss chips by 5;
			ItemGain TodtGrains Beer by 6;
		-- "Tell the speaker nevermind and step back from the gang members.":
			LineBreak;
			say "     Deciding not to trade right now, you tell the guy nevermind and take a step back from the front of the truck. He lets out an unbothered grunt and gives a casual shrug of his broad shoulders, already turning back toward his crew. 'Suit yourself. You know where to find us,' he tosses back as the watchful eyes of the gang slowly lose interest in you.";

to TruckerGangIntro:
	say "     Stepping forward a pace, you give a casual wave and introduce yourself, keeping your tone friendly while explaining you're a friend of a friend who came looking to trade. The buff part-wolf man only half listens, nodding along distractedly while rubbing the back of his neck - probably figuring nobody sticks around long enough to matter during a nanite outbreak anyway. 'Yeah, yeah, whatever, buddy. Name's Jerry,' he grunts once you wrap up, flashing sharp canine teeth in a lazy grin before jerking a thumb over his shoulder toward the transport truck. 'And you don't gotta bother learning the names of the rest of these fuckers.' A couple of half-transformed guys lounging on wooden crates nearby let out amused jeers and protest loudly, drawing a broad, unbothered smirk from Jerry as he waves them off without even looking back.";
	say "     'We're the Eleventh Street Gang,' Jerry goes on, shrugging his heavy shoulders with a wry snort. 'Well, what's left of it, anyway. Eleventh Street itself doesn't really exist no more - not since that giant dinosaur sex orgy kicked off over there and flattened half the damn buildings. Still, who gives a shit about street names? We're set up right here, and we got the goods.' Leaning an elbow against the open cargo bay of the truck, he taps a crate full of bottles with one clawed finger. 'Rules are simple: one decent food item - properly sealed, none of that sketchy half-eaten crap - gets you one bottle of beer. And since we're feeling real generous today, five pieces gets you a whole six-pack, hah! Just keep your hands to yourself and we'll get along fine.'";
	TraitGain "TruckerGangIntroduced" for Trucker Gang Members;

to TruckerGangNews:
	say "     Walking up to the back of the transport truck, you give Jerry a casual nod and ask what has been going on around this part of town lately. The buff wolf-hybrid looks you up and down with a brief, appraising grin, letting out an amused snort as he leans an elbow against a stacked wooden crate. 'Still kicking around, huh? Guess you're tougher than you look,' he remarks, scratching the fur along his thick jawline while his digitigrade paws shift on the asphalt. 'Around here? Same old, same old, buddy. Whole city's going straight to hell in a handbasket, and meanwhile we're living the good life right here in the alley - got shade, got beer, got snacks, and nobody breathing down our necks. Though things do get entertaining from time to time...'";
	let Z be a random number from 1 to 8;
	if Z is:
		-- 1:
			say "     'Take yesterday afternoon,' Jerry starts, leaning in a bit with a wicked chuckle as a couple of gang members sitting near the open cargo doors perk up to listen. 'Everything's nice and quiet, right? Half the crew's lounging around shooting the shit, cracking open a cold one, when this massive shadow suddenly blacks out the whole damn alley. I look up, and I swear to god there's a truck-sized wyvern screaming right over the rooftops! Thing's got some poor bastard in tactical gear clutched in its big scaly claws, kicking and yelling his lungs out as they haul ass across the sky. Fucking wings were huge - kicked up enough wind to rattle the scaffold and nearly rip our tarp straight off its zip-ties!'";
			WaitLineBreak;
			say "     'Shit rained brick dust straight into my open bottle!' one of the hybrids leaning against the brick wall chimes in, shaking his head with an annoyed laugh while taking a drag off his cigarette. 'Yeah, and Marcus nearly pissed himself diving under the truck!' Jerry barks back with a loud, booming laugh, earning a middle finger from a muscular lizard-man unloading boxes nearby. 'Hey, man, I thought that scaly fucker was circling back for seconds!' Marcus shoots back, drawing another round of jeers from the crew. Jerry just shakes his head, still grinning broadly. 'Either way, the beast banked off toward the skyline, and the guy in its claws stopped yelling pretty quick. Better him than us, that's for damn sure.'";
		-- 2:
			say "     'You should've seen the dumb thing that squeezed in here a couple days back,' Jerry laughs, his sharp canine teeth flashing as a couple of guys lounging by the back door immediately start grinning. 'Little latex fox - shiny red and white rubber from nose to tail - wriggled right under the loose corner of the tarp out front. Must've smelled the tires on the truck or something, [']cause it trots straight past the crates, locks eyes on my leg, and immediately wraps its paws around my shin to start humping my boot! Squeaking and creaking like an old mattress the whole damn time, dripping clear lube all over my jeans like it actually stood a chance. Thing was so horny its little red shaft was smacking against my calf!'";
			WaitLineBreak;
			say "     'Man, I didn't think rubber could stretch that far till Dave and the twins got hold of it!' another gang member hollers from the back of the truck, bursting into loud laughter. Jerry smirks and nods, rubbing the back of his neck. 'Yeah, figured if the little toy wanted dick so bad, we might as well give it a proper welcome. Three of the guys pinned it over a pallet and took turns stretching its rubbery throat and ass wide until its white belly bulged right out. Filled it so full of cum it couldn't even stand straight! When they finally popped out and chucked it back under the tarp, the stupid thing went wobbling down the street, squeaking happily and leaking white spunk out both ends.'";
		-- 3:
			say "     'Had some real genius try sneaking up on us last night,' Jerry chuckles, gesturing toward the dim corner leading back toward the scaffold. 'Some guy lugging a heavy crowbar must've spotted the loose edge of the tarp from the avenue and thought he stumbled onto an unguarded stash. We hear his boots crunching on gravel around the bend, so I signal the crew to stay quiet and let him walk right in. Sure enough, the bastard creeps around the corner, sees the open back of this transport truck, and practically starts drooling over all the crates - completely missing the fact that half a dozen of us were sitting right there in the dark shadows watching his every move. Didn't even bother checking behind the dumpsters first!'";
			WaitLineBreak;
			say "     'Should've seen his face when Tommy tapped a heavy wrench right against the back of his head!' a burly pit-bull hybrid sitting on an overturned bucket laughs, slapping his thigh. 'Dropped that crowbar faster than a hot brick!' Jerry grins wide, flashing his fangs as he leans back against the truck frame. 'Damn right he did. Told him nobody slips past our tarp without paying the proper toll. We took his crowbar, emptied his backpack, and made him hand over his boots and jacket just to make sure the lesson stuck. Let him keep his boxers, though - we ain't total savages. Turned him loose back onto the street in his socks, and I bet he didn't stop running for five whole blocks! Gotta protect the stash, right?'";
		-- 4:
			say "     'Speaking of folks sneaking under the tarp, we had a real desperate little tramp wander in here a couple days ago,' Jerry says with an amused shake of his head, drawing a series of knowing snickers from two guys leaning by the back door. 'Dude was half-changed, wearing barely anything, and sweating bullets - totally strung out on nanite heat. Walks right up to the truck with empty pockets, drops straight down onto his knees in the dirt, and starts begging to work off a bottle of beer with his mouth and ass. Told us straight up he didn't have a single scrap of food to trade, just wanted to take as many cocks as it took to earn a drink. Even started tugging at my shorts right there in front of everybody! Didn't take much convincing for the crew to take him up on it.'";
			WaitLineBreak;
			say "     'Hell yeah, didn't waste a drop!' one of the gang members sitting by the truck chuckles, nudging the guy next to him. Jerry smirks and shrugs broadly. 'Look, we ain't ones to turn down free entertainment when a slut practically bends himself over the crates. Four of the guys lined up and ran a proper train on him behind the cab - pounded both ends until he was cross-eyed, groaning, and leaking cum all over his belly. Funny part is, once everybody finished blasting loads into him and he held out his shaky hand for his beer, I just looked down and told him cashless credit ain't accepted - still one sealed bag of chips per bottle! Bastard looked shocked, then dragged his messy ass back under the tarp empty-handed.'";
		-- 5:
			say "     'Funny thing is, Big Sal here went for a little walk around the block yesterday morning,' Jerry says, jerking his thumb toward a thick-necked bull-hybrid sitting on a crate near the building wall. 'Guy comes back laughing his ass off so hard he can barely catch his breath. Turns out he strolled right past that shiny glass law firm down the avenue - Blackwood & Thorne, every single window intact, lights blazing like nothing ever happened. Sal peeks through the front glass expecting to find an abandoned office, and instead there's over two dozen transformed wolves running around inside in ripped blazers and loosened ties, carrying tall stacks of paper like it's still Monday morning! Even got a copier humming away in the back!'";
			WaitLineBreak;
			say "     'Best part wasn't even the paperwork!' Big Sal chimes in, slapping a heavy hand on his knee as two other gang members snicker from the open cargo bed. 'Two big partners in charcoal jackets were snarling at each other across a conference table while interns knelt right between their legs sucking them off! Another one had an aide bouncing on his lap right on top of a pile of legal folders!' Jerry shakes his head with a broad, toothy grin, letting out a low chuckle. 'Leave it to damn lawyers to keep billing hours through the end of the world. Told Sal never to tap on that glass - last thing we need is twenty horny wolves trying to serve us a subpoena. We'll stick to our side of the tarp!'";
		-- 6:
			say "     'Got pretty tense out front a couple mornings back, though,' Jerry admits, his grin fading into a wry, cautious smirk as a couple of gang members nearby nod slowly. 'Right around sunrise, we hear this heavy clomping echoing down the avenue - sounds like a whole cavalry charge coming straight up the asphalt. I crack the loose corner of the tarp just an inch to peek out, and sure enough, eight massive equine horsemen come jogging right past our scaffold. Six-and-a-half-foot stallions built like brick shithouses, muscles rippling under their coats, and half of [']em hauling dazed, half-changed captives slung straight over their broad shoulders like hunting trophies! Laughing and joking the whole way!'";
			WaitLineBreak;
			say "     'Good thing we never pulled that scaffold down,' one of the guys sitting near the building's back door mutters, taking a long pull from a beer bottle. 'Yeah, no shit,' Jerry agrees with a sharp nod, tapping the side of the truck. 'Whole crew stayed dead silent until those hooves faded out down by the intersection. Look, we got a bunch of tough bastards back here and plenty of heavy tools, so I ain't saying we couldn't hold our own if forced. Still, picking a brawl with a herd of giant horse-bros when we got a good thing going here would be plain stupid. That dirty tarp kept us invisible, and I'm more than happy to let them gallop right on past toward their stables. Smart beats loud every day of the week.'";
		-- 7:
			say "     'You missed a real show right here in the alley two nights ago,' Jerry chuckles, gesturing back toward the open rear doors of the transport truck while two hybrids inside exchange guilty, smirking glances. 'Sent Ricky and two of the guys up into the back to reorganize a couple crates of beer and check what else was buried behind the canned goods. Well, apparently Ricky knocks over a dusty carton from some novelty shop that got loaded in before the chaos, and next thing anybody knows, half a dozen industrial bottles of slick, scented lube roll straight across the wooden floor. Quiet gets real suspicious back there after about five minutes. Then the whole damn trailer starts bouncing on its axles!'";
			WaitLineBreak;
			say "     'Thought an earthquake hit the high-rises!' a wiry raccoon-anthro leaning by the wall yells out, bursting into laughter while pointing up at the truck bed. 'Springs were squeaking so loud you could hear [']em clear down to the tarp!' Jerry grins broadly, shaking his head with an amused snort. 'Swear to god, those three went at it for an hour - slapping flesh, loud groans echoing out the open cargo bay, and the whole truck rocking side to side like a broken washing machine. When they finally crawled back out into the daylight, slicked up in lube and dripping cum from head to toe, Ricky had the nerve to claim they were just checking the shock absorbers! Yeah, right - checking them from the inside out!'";
		-- 8:
			say "     'Had a cheeky stray try his luck sneaking in through the back door of that building yesterday,' Jerry laughs, jerking his chin toward the propped-open doorway behind him while a scarred canine leaning by the frame smirks proudly. 'Must've climbed through a busted fire escape on the far side and figured he could ambush whoever was standing lookout. Smooth little panther-anthro - all sleek black fur, tight waist, and way too cocky for his own good. Drops down off the stairwell right behind Vic here, thinking he's gonna tackle him and take whatever loot we got lying around. Big mistake, considering Vic heard his claws scrape the linoleum two seconds before he even jumped. Caught him mid-air by the scruff!'";
			WaitLineBreak;
			say "     'Talk about instant karma,' Vic rumbles from the doorway, flexing one heavy, furred shoulder with a low chuckle. 'Soon as I slammed him onto the wooden pallets, half the crew came piling in to see what the noise was about.' Jerry flashes a wicked grin, resting his hands on his hips. 'Panther realized quick he wasn't getting out of a beatdown, so he flipped straight to begging and offering up his tail if we went easy on him. Crew wasn't about to say no to that - pinned his wrists over the pallets and took turns breeding that tight black ass sore for an hour straight. When we finally turned him loose under the tarp, he staggered down the street bow-legged, dripping white seed down both thighs. Bet he thinks twice before picking this alley again!'";
	say "     Jerry wraps up his story with a lazy chuckle, fishing a crumpled pack of cigarettes from his pocket and tapping one out before lighting it up. Around the dim alley, the rest of the Eleventh Street Gang settles back into their usual routine - someone inside the transport truck whistles off-key while shifting heavy crates, and a pair of hybrids by the back door trade quiet jokes over a shared bag of snacks. Taking a slow drag and blowing a stream of gray smoke toward the brick walls, Jerry leans comfortably against the truck and gives you an easy, unhurried nod, content to let the afternoon drift by in their hidden corner of the city.";

TruckerGang ends here.

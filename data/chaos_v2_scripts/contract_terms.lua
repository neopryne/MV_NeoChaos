--[[

    Boons banning weapons cannot appear with banes buffing them, and once removed, those boons can no longer spawn.
    Some banes can stack.

lots of the weapon-affecting things are going to work like UWM.

Banes will never happen more than once.  Boons can happen repeatedly.


Contract terms have a set of tags
    Associated type
    actually does anything else matter?
    maybe not now but tags are a nice system to have
    perhaps I sort them by type first?  Manually?

All of the augment stuff only runs when you get it, but the lua has to run on load every time.
So if you add player augs with lua, you have to track it in pvs.

Boons are the worst type of judge thing, because they're crew specific, and you're so unlikely to get them.
So I think in the boon draft that you should always get a boon for a crew that's on your ship.





Positive (Only applicable to the player)
"~ type weapons charge +50% faster."
"~ have +100% Accuracy"
"~ pop +1 Shields"
"weapons have halved radius."
"~ have a +50% Chance to dodge defense drone shots."

Negative
"Enemy Crew Gain +100% Sabotage Speed"
"Damaged Systems via Fire/Sabotage deal 2 Hull DMG instead of 1. 
Each System Level Sabotaged deals 1 Hull DMG)" 
"Using cloak will ionize the hacking system." (and vice versa) ok whatever
“Teleporter has +15s Cooldown” uh ok.  be more impactful on cloak or hack.
"Enemy crew will be censored, their sprites will be replaced with silhouettes and their descriptions and health will not be readable." (am not TOO Sure how doable it is but if it is it'd be sick)

Neutral
"Some Enemy crew may be replaced with *any* Non-unique crew type."
"Future sectors will contain additional Chaotic Renegades."
“All Crew Gain +25% DMG Received”
"All crew Suffocation damage is converted into healing."
“All Crew Deal +30% Combat DMG”



All boons
All Bindings

Available boons / bindings
on game load, copy all to available
when you add/load a term, find its incompatibilities and remove them from available
beam = 3, anti-beam = -3.  
typeless things have nil type.  -nil is not a concept.



]]

local userdata_table = mods.multiverse.userdata_table
local vter = mods.multiverse.vter
local get_room_at_location = mods.multiverse.get_room_at_location
local Brightness = mods.brightness
local lwl = mods.lightweight_lua

local function NOOP() end


